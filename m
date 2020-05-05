From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Tue, 05 May 2020 11:33:08 +0000
Message-ID: <86900.rc420041031@nixpkgs.nixlore.dev>
In-Reply-To: <86900.rc420024923@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.rc420024923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r420041031
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/cmake-disable-auth-pam-testing.patch b/pkgs/servers/sql/mariadb/cmake-disable-auth-pam-testing.patch
> @@ -0,0 +1,12 @@
> [...]
> +index a556b870..918a26f9 100644
> +--- a/plugin/auth_pam/CMakeLists.txt
> ++++ b/plugin/auth_pam/CMakeLists.txt
> +@@ -22,7 +22,6 @@ IF(HAVE_PAM_APPL_H)
> +                    COMPONENT Server)
> +   ENDIF()
> +   IF(TARGET auth_pam OR TARGET auth_pam_v1)
> +-    ADD_SUBDIRECTORY(testing)

Singly. This patch remove directories `./result/OFF/suite/plugins/pam` and files `pam_mariadb_mtr.so`, `mariadb_mtr`. https://jira.mariadb.org/browse/MDEV-21654
