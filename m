From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Structured patches
Date: Tue, 27 May 2025 05:22:14 +0000
Message-ID: <39392.c2911136135@nixpkgs.nixlore.dev>
In-Reply-To: <39392@nixpkgs.nixlore.dev>
References: <39392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39392#issuecomment-2911136135
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I’ve stumbled across this issue, I’m going to note some of my thoughts on it.

I’m going to classify this into two different categories of concerns:
#### Vulnerability tracking
I believe CVE tracking is entirely resolved by convention established in #15660.
We know the package `version`, and we can see what `patches` are applied. So as long as patch files are named after the CVEs they resolve, we don’t need to maintain additional metadata for this.

I’m not certain whether ‘severity: security’ is still appropriate for this issue.

#### Other information
In general, I believe the patch description should detail why a patch exists.
I am quite opinionated about this—I strongly dislike bare diffs.
Why does this patch exist? Is it still needed? Does it have security implications? Is it Nixpkgs-specific?

Benefits of writing a patch description:
- You get to explain _why_ a patch exists, bound directly to the patch itself.
- it is easy to classify a patch as NixOS-specific or upstreamable—if you need to reference Nix within the description, it likely only belongs in Nixpkgs; otherwise, you’ve already written the PR/commit message and can easily send the patch to upstream.
- You can link to any relevant issues, discussions, commits, PRs, etc.. This makes it _far_ easier to later determine if a patch is still necessary.

(Of course, this isn’t relevant to retrieving existing patches with `fetchpatch`. Besides setting the name to the CVE number for security fixes, I recommend commenting `fetchpatch` uses with any relevant information.)

---

For those new to writing patch messages, instead of using `git diff > foo.patch`, you can commit your modifications and then use `git format-patch -1` to generate a patch file with your commit message and other metadata included. Just rename it to remove the numbered prefix.
- If the source isn’t a git repo, make an initial commit of the unmodified state first.
- Add `--no-encode-email-headers` if your title is non-ASCII. (Or set`format.encodeEmailHeaders false` if you never email patches.) It’s also fine to manually fix it with your text editor.
