From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmobar: tzdata patch
Date: Tue, 26 Nov 2019 16:35:32 +0000
Message-ID: <73510.c558712564@nixpkgs.nixlore.dev>
In-Reply-To: <73510@nixpkgs.nixlore.dev>
References: <73510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73510#issuecomment-558712564
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until upstream releases xmobar 0.32, here's an example of a nixpkgs overlay to install xmobar from upstream's Git master branch:

```
self: super: 
{
  xmobar = super.xmobar.overrideAttrs (oldAttrs: rec {
    name = "xmobar-git";

    src = self.fetchFromGitHub {
      owner = "jaor";
      repo = "xmobar";
      rev = "c175588099632c474f988fb4a61ab51ad2523975";
      sha256 = "0z6j9i48ll58wlmvllj5mi9k8p4mgpylnsj9mbilmah1bhs192qi";
    };
  });
}
```
I'm now using the above instead of this PR.
