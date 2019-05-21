From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Tue, 21 May 2019 07:29:14 +0000
Message-ID: <61114.rc285884652@nixpkgs.nixlore.dev>
In-Reply-To: <61114.rc285088819@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.rc285088819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r285884652
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/with-packages/test.rb b/pkgs/development/ruby-modules/with-packages/test.rb
> @@ -0,0 +1,76 @@
> [...]
> +TEST
> +
> +tmpdir = File.expand_path(File.join(__dir__, 'tests'))
> +FileUtils.rm_rf(tmpdir)
> +FileUtils.mkdir_p(tmpdir)
> +
> +failing = test_cases.reject do |name, test_case|
> +  test_case = <<-SHELL

Yeah, my rubocop somehow is stuck at 2.2 or 2.3 and doesn't accept the syntax. I think we can remove this file anyway since we have the `test.nix`
