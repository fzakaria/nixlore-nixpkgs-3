From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy-mpris: init at 3.0.1 mopidy-somafm: init at 2.0.0 mopidy-youtube: 2.0.2 -> 3.0 mopidy-gmusic: 3.0.0 -> 4.0.0
Date: Tue, 19 May 2020 16:48:43 +0000
Message-ID: <78361.c630945155@nixpkgs.nixlore.dev>
In-Reply-To: <78361@nixpkgs.nixlore.dev>
References: <78361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78361#issuecomment-630945155
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balsoft I just set up a new instance of mopidy, and did a `mopidy gmusic login` and it worked fine. Note that there's an unfortunate bug https://github.com/mopidy/mopidy-gmusic/issues/231 which causes no tracks to appear when trying to select an album/artist (e.g. in ncmpcpp, pressing "2", Google Play Music -> Albums -> etc), but playing tracks from the All tracks view still works. It was fixed between the last release and master; you can use the following overlay to use the version currently on master of mopidy-gmusic instead:

```
self: super:
{
  mopidy-gmusic = super.mopidy-gmusic.overrideAttrs (oldAttrs: rec {
    src = self.fetchFromGitHub {
      owner = "mopidy";
      repo = "mopidy-gmusic";
      rev = "a4a78463b9765af62dd8662d45c2f8d9718f2d63";
      sha256 = "116h7v35vy0pvkab0diwfyrf8lcpbam9can8vx5cyjqxhazigzj7";
    };
  });
}
```
