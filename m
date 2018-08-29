From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Wed, 29 Aug 2018 00:47:54 +0000
Message-ID: <45638.rc213515737@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213104742@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213104742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213515737
X-GitHub-Login: aanderse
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

I've modified this so the user can explicitly set the path for the system incrontab. Each users incrontab will still rely on the packages available to that user, but that can still work out reasonably well considering the users.users.<name>.packages option.
