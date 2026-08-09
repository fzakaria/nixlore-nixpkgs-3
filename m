From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:33:09 +0000
Message-ID: <550761.rc3743959105@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743788788@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743788788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743959105
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809133309.FD7zIw1bEBprbBXfluVHK8MLrGqX12z3dsKUNnt7s18@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtgrpc.nix b/pkgs/development/libraries/qt-6/modules/qtgrpc.nix
> @@ -17,4 +20,20 @@ qtModule {
>      protobuf
>      grpc
>    ];
> +
> +  nativeBuildInputs = [
> +    protobuf # for protoc executable

The log complained about missing protoc so adding it to `nativeBuildInptus` seems necessary, but I have not checked if we could (re)move it from `buildInputs`.
