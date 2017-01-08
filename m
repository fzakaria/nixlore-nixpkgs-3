From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Sun, 08 Jan 2017 00:00:24 +0000
Message-ID: <21734.c271119112@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271119112
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh:

Fair point, the tool probably could now edit a file in-place. Actually the code should already work, we might just want to make it the default mode of operation.

As for where the arguments live, you're right that they're _basically_ the same, but I don't want to _force_ them to be the same (as your proposal would do).

In fact one of the first things I tried involved extra arguments which mean nothing to the fetcher. e.g.:

```
{
  "type": "fetchFromGitHub",
  "rev": "version-{version}",
  "version": "1.2.3",
  (...)
}
```

Here the fetcher doesn't know or care about `version`, because it's used to generate `rev`. But I still want it to appear in the results so that I can `inherit (importSource ./src.json) src version;`.

Ultimately the format of src.json is just an implementation detail, since the logic for generation and consumption is all in one place. So I don't mind what it looks like, as long as it works ;)

----

@garbas

> you still need to figure out manually which is the new revision

Well, that depends. If you do have an automated way of knowing what the latest release is, you could always generate src.in.json (or just pass along that information as a command line argument). Or if it's general enough, add it to the relevant nix-prefetch-source handler.

> none of the update scripts are that generic as described here. example: when fetchFromGitHub is used you also need to know which update policy you would follow. should you follow the master branch, some other branch, etc...

For this example you would specify which branch to track using the `rev` argument. And the inputs given to the git fetcher in `nix-prefetch-src` are not locked down - if there's need for it, we can add more attributes which drive the decision of what to update.

I did know about the `update.nix` script, it's actually part of what motivated me to write this utility :)

As far as I can see, you'd more or less be implementing the same logic whether you do it in `fetchgit.updateScript` or in nix-prefetch-source's `fetchgit` handler. You could rewrite one to the other easily enough, e.g.:

If we put the logic in nix-update-source, `fetchgit.updateScript` can execute nix-update-source with its attrs converted to JSON (or as command line args). And with fetchgit, nix-update-script could still exist but would have to pass all its paramaters to the individual fetcher update scripts in via environment variables or something.

Personally, I think it's cleaner to use JSON or command line arguments over env vars, and I think that implementing this in each fetcher would lead to inconsistent behaviour and ad-hoc argument parsing (as we already have with the various prefetch scripts), but I really don't mind _where_ this functionality lives.

---

I didn't mention it earlier because my initial description was already long enough, but one more thing I'd like to have is a minimal way of specifying some arbitrary source code from the internet. One neat thing that putting everything in `src.json` gives us is that I can minimally reference a specific version of some software with an embedded nix expression in a very generic way - i.e.:

```
buildUpstream = srcJson: callPackage (importSource srcJson) {};
```

Mostly I use this for development versions, and don't expect it to appear in nixpkgs proper. But it's still a very useful thing to enable.

Keeping the logic in fetcher-specific nix expressions wouldn't easily allow this, as the information about _which_ fetcher to use wouldn't be part of the JSON. You'd have to write:

```
buildUpstreamGit = srcJson: callPackage (fetchgit (importJSON srcJson)) {};
buildUpstreamUrl = srcJson: callPackage (fetchurl (importJSON srcJson)) {};
(...)
```

Basically I want to make sure that I can blindly import a piece of code from somewhere without knowing anything about it, using only the machine-generated `src.json`. If your approach can do that cleanly, then again - I don't really mind which way it's implemented :)
