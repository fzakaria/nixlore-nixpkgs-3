From: "jolmg" <jolmg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get nokogiri, a rails dependency, to build with bundlerEnv
Date: Fri, 16 Sep 2016 05:47:40 +0000
Message-ID: <18401.c247523161@nixpkgs.nixlore.dev>
In-Reply-To: <18401@nixpkgs.nixlore.dev>
References: <18401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18401#issuecomment-247523161
X-GitHub-Login: jolmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this line:

https://github.com/NixOS/nixpkgs/blob/release-16.03/pkgs/development/interpreters/ruby/bundler-env/default.nix#L36

which seems to allow specifying other gems in the gemset as dependencies, passing their derivations as propagatedBuildInputs of the dependent. I tried changing the gemset.nix package to this:

``` nix
{
  pkg-config = {
    version = "1.1.7";
    source = {
      type = "gem";
      remotes = ["https://rubygems.org"];
      sha256 = "0lljiqnm0b4z6iy87lzapwrdfa6ps63x2z5zbs038iig8dqx2g0z";
    };
  };
  nokogiri = {
    version = "1.6.8";
    dependencies = ["pkg-config" "mini_portile2"];
    source = {
      type = "gem";
      remotes = ["https://rubygems.org"];
      sha256 = "17pjhvm4yigriizxbbpx266nnh6nckdm33m3j4ws9dcg99daz91p";
    };
  };
  mini_portile2 = {
    version = "2.1.0";
    source = {
      type = "gem";
      remotes = ["https://rubygems.org"];
      sha256 = "1y25adxb1hgg1wb2rn20g3vl07qziq6fz364jc5694611zz863hb";
    };
  };
}
```

but that still gives me the same error.

I listed the files in /nix/store/nj7cq3zmci9vd3x1fzqmkw1dk252y48g-ruby2.3.0-p0-nokogiri-1.6.8, but I didn't find the files of its dependencies symlinked in there. I'm going to search to see if their gem paths are included in GEM_PATH before executing extconf.rb.
