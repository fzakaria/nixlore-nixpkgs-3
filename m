From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] displaylink: changed systemd start to not block
Date: Sun, 09 Dec 2018 11:39:33 +0000
Message-ID: <51760.rc240033425@nixpkgs.nixlore.dev>
In-Reply-To: <51760.rc240033141@nixpkgs.nixlore.dev>
References: <51760@nixpkgs.nixlore.dev> <51760.rc240033141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51760#discussion_r240033425
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/displaylink/udev-installer.patch b/pkgs/os-specific/linux/displaylink/udev-installer.patch
> @@ -0,0 +1,18 @@
> +--- a/udev-installer.sh	2018-12-09 12:05:53.772318942 +0100
> ++++ b/udev-installer.sh	2018-12-09 12:06:19.939947629 +0100
> +@@ -21,12 +21,12 @@
> +   cat <<'EOF'
> + start_service()
> + {
> +-  systemctl start dlm
> ++  @systemd@/bin/systemctl start dlm

Fixed, thanks for pointing it out :)
