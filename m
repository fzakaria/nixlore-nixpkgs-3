From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: Fail build on wrong gn args
Date: Tue, 19 Jun 2018 00:31:12 +0000
Message-ID: <42189.c398236907@nixpkgs.nixlore.dev>
In-Reply-To: <42189@nixpkgs.nixlore.dev>
References: <42189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42189#issuecomment-398236907
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion: We switch https://github.com/NixOS/nixpkgs/blob/4f9f2cbb40d37f975fd71693941973b36c1569ca/pkgs/applications/networking/browsers/chromium/common.nix#L262

to

```
      gn gen --args=${escapeShellArg gnFlags} out/Release | tee gn-gen-outputs.txt

      # Fail if `gn gen` contained a WARNING.
      ! grep -o WARNING gn-gen-outputs.txt
```
