From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Tue, 20 Sep 2016 17:15:14 +0000
Message-ID: <18792.rc79663787@nixpkgs.nixlore.dev>
In-Reply-To: <18792@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r79663787
X-GitHub-Login: Mic92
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

is `default_dir` not the same as `user_dir` in this case?
