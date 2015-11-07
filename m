From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_paredit:_added_Minor_Emacs_mode_for_performing_?= =?utf-8?q?structured_editing_of_=E2=80=A6?=
Date: Sat, 07 Nov 2015 20:27:47 +0000
Message-ID: <10850.c154745383@nixpkgs.nixlore.dev>
In-Reply-To: <10850@nixpkgs.nixlore.dev>
References: <10850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10850#issuecomment-154745383
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All you need is to add

  paredit = trivialBuild rec {
    pname = "paredit-${version}";
    version = "25";
    src = fetchgit {
      url = http://mumble.net/~campbell/git/paredit.git/;
      rev = "9a696fdcce87c9d9eec4569a9929d0300ac6ae5c";
      sha256 = "13wjqimp2s6pwcqix8pmsrk76bq1cxlnwmj3m57bb5y60y67vp9l";
    };
    meta = {
      homepage = http://www.emacswiki.org/emacs/ParEdit;
      description = "Minor Emacs mode for performing structured editing of S-expression data";
      license = gpl3Plus;
    };
  };

to top-level/emacs-packages.nix and should be done.
