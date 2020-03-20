From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Fri, 20 Mar 2020 10:22:32 +0000
Message-ID: <77383.rc395546043@nixpkgs.nixlore.dev>
In-Reply-To: <77383.patch.936b828a6377@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev> <77383.patch.936b828a6377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#discussion_r395546043
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/online/loolforkit-env-path.patch b/pkgs/applications/office/libreoffice/online/loolforkit-env-path.patch
> @@ -0,0 +1,16 @@
> [...]
> +--- a/wsd/LOOLWSD.cpp
> ++++ b/wsd/LOOLWSD.cpp
> +@@ -1645,6 +1645,11 @@ bool LOOLWSD::createForKit()
> +     std::string forKitPath = "strace";
> + #else
> +     std::string forKitPath = Path(Application::instance().commandPath()).parent().toString() + "loolforkit";
> ++
> ++    const char *envPath = std::getenv("LOOL_FORKIT_PATH");

Upstream might also accept this one.
