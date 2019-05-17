From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Fri, 17 May 2019 11:42:17 +0000
Message-ID: <61114.rc285088819@nixpkgs.nixlore.dev>
In-Reply-To: <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r285088819
X-GitHub-Login: alyssais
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

```suggestion
  test_case = <<~SHELL
```
Will let you indent the below nicely.
