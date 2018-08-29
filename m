From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Wed, 29 Aug 2018 14:58:15 +0000
Message-ID: <45638.rc213713292@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213104742@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213104742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213713292
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default_path.patch b/pkgs/tools/system/incron/default_path.patch
> @@ -0,0 +1,36 @@
> [...]
> + 
> + PROC_MAP UserTable::s_procMap;
> + 
> +@@ -597,12 +594,20 @@ void UserTable::RunAsUser(std::string cmd) const
> +     if (clearenv() != 0)
> +       goto failed;
> + 
> ++    // try to recreate the user path as best as possible

On the other hand, the original code also does not try to emulate user’s PATH, so maybe we can just take the `config.system.path` from the service.
