From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC needs libaacs for encrypted Blu Ray
Date: Sat, 22 Jun 2019 05:12:50 +0000
Message-ID: <63641.c504631235@nixpkgs.nixlore.dev>
In-Reply-To: <63641@nixpkgs.nixlore.dev>
References: <63641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63641#issuecomment-504631235
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that the following is actually all that is needed:

``` nix
{
  nixpkgs.overlays = [
    (
      self: super: {
        libbluray = super.libbluray.override {
          withAACS = true;
          withBDplus = true;
        };
      }
    )
  ];
}
```
Found that in @jluttine's config (via some IRC log stalking.) I'm curious how `withAACS` and `withBDPlus` are supposed to work [here](https://github.com/NixOS/nixpkgs/blob/6f40e5d9a296af6ea2d919f06c07102fae0386e2/pkgs/development/libraries/libbluray/default.nix#L12)... my naive assumption was that just having libaacs and libbdplus in your packages would do it, but that wasn't it. Is an override the "correct" way? With a satisfactory answer, this issue can be closed.
