From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Tue, 20 Sep 2016 17:25:25 +0000
Message-ID: <18792.rc79666124@nixpkgs.nixlore.dev>
In-Reply-To: <18792.rc79663787@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev> <18792.rc79663787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r79666124
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/operating_system.rb b/pkgs/development/interpreters/ruby/operating_system.rb
> @@ -0,0 +1,36 @@
> [...]
> +      user_home ? user_dir : _ruby_install_dir
> +    end
> +
> +    # Default gem load path. Changes the ordering to put the default first.
> +    def default_path
> +      path = []
> +      path << default_dir
> +      path << user_dir if user_home && File.exist?(user_home)

Yes this is going to change again
