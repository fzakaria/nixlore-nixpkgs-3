From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-hardkernel: Init at 4.14.47-139
Date: Sun, 10 Jun 2018 09:03:39 +0000
Message-ID: <41782.c396033216@nixpkgs.nixlore.dev>
In-Reply-To: <41782@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782#issuecomment-396033216
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're interested, I had a similar-ish config that also automatically splits version numbers:

```
  # modDirVersion needs to be x.y.z.
  modDirVersion = head (stdenv.lib.splitString "-" version);

  # branchVersion needs to be x.y.
  extraMeta.branch = with stdenv.lib; concatStrings (intersperse "." (take 2 (splitString "." modDirVersion)));
```

And, thanks for submitting this PR!  I've also been running NixOS on a ODROID HC2 for a couple months now with no trouble, but never got around to submitting a PR for kernel support - much appreciated 😀
