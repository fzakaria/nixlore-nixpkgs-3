From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Tue, 14 Apr 2020 12:52:02 +0000
Message-ID: <83597.rc408111004@nixpkgs.nixlore.dev>
In-Reply-To: <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev> <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#discussion_r408111004
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dgedit/default.nix b/pkgs/applications/audio/dgedit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook wrapQtAppsHook ];
> +  buildInputs = [ qtbase qtx11extras qttools libao libsndfile ];
> +
> +  meta = with stdenv.lib; {
> +    description = "the DrumGizmo drumkit editor";
> +    homepage = "https://drumgizmo.org/";
> +    license = licenses.gpl3Plus;

The licensing situation of this project seems a bit mixed. The program (menu Help/about/License) displays a  GPL 3, calls it GPL (without version number), but the source files say "GPL version 2 or later" :confused:. Obviously, GPL 3 is included in "or later". I don't know what we should do here, maybe ask upstream to clarify? Is this actually a problem?
