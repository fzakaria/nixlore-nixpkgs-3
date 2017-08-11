From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introducing mkRustCrate
Date: Fri, 11 Aug 2017 13:46:00 +0000
Message-ID: <24991.c321816064@nixpkgs.nixlore.dev>
In-Reply-To: <24991@nixpkgs.nixlore.dev>
References: <24991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991#issuecomment-321816064
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Look at the new output format of the script that produces nix files. The source of everything is still at the same place:

https://nest.pijul.com/pmeunier/nix-rust

I agree that crates from crates.io can now be packaged into nix.
Something needs to be written to maintain an updated version of all packages on crates.io. Maybe in an overlay, to avoid automatic commits?
```nix
with import <nixpkgs> {};
let release = true;
    verbose = true;
    aho_corasick_0_6_3_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "aho-corasick";
      version = "0.6.3";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/aho-corasick/0.6.3/download";
        sha256 = "1cpqzf6acj8lm06z3f1cg41wn6c2n9l3v49nh0dvimv4055qib6k";
        name = "aho-corasick-0.6.3.tar.gz";
      };
      libName = "aho_corasick";
      crateBin = [ {  name = "aho-corasick-dot"; } ];
      inherit dependencies features release verbose;
    };
    env_logger_0_4_3_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "env_logger";
      version = "0.4.3";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/env_logger/0.4.3/download";
        sha256 = "0nrx04p4xa86d5kc7aq4fwvipbqji9cmgy449h47nc9f1chafhgg";
        name = "env_logger-0.4.3.tar.gz";
      };
      inherit dependencies features release verbose;
    };
    lazy_static_0_2_8_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "lazy_static";
      version = "0.2.8";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/lazy_static/0.2.8/download";
        sha256 = "1xbpxx7cd5kl60g87g43q80jxyrsildhxfjc42jb1x4jncknpwbl";
        name = "lazy_static-0.2.8.tar.gz";
      };
      inherit dependencies features release verbose;
    };
    libc_0_2_29_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "libc";
      version = "0.2.29";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/libc/0.2.29/download";
        sha256 = "1h1mbhr3n6m40img43x7adh521g2475zg0hqvkgjkv9snbknsrhh";
        name = "libc-0.2.29.tar.gz";
      };
      inherit dependencies features release verbose;
    };
    log_0_3_8_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "log";
      version = "0.3.8";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/log/0.3.8/download";
        sha256 = "1c43z4z85sxrsgir4s1hi84558ab5ic7jrn5qgmsiqcv90vvn006";
        name = "log-0.3.8.tar.gz";
      };
      inherit dependencies features release verbose;
    };
    memchr_1_0_1_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "memchr";
      version = "1.0.1";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/memchr/1.0.1/download";
        sha256 = "071m5y0zm9p1k7pzqm20f44ixvmycf71xsrpayqaypxrjwchnkxm";
        name = "memchr-1.0.1.tar.gz";
      };
      libName = "memchr";
      inherit dependencies features release verbose;
    };
    nix_test_0_1_0_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "nix-test";
      version = "0.1.0";
      src = ../nix-test;
      inherit dependencies features release verbose;
    };
    regex_0_2_2_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "regex";
      version = "0.2.2";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/regex/0.2.2/download";
        sha256 = "1f1zrrynfylg0vcfyfp60bybq4rp5g1yk2k7lc7fyz7mmc7k2qr7";
        name = "regex-0.2.2.tar.gz";
      };
      inherit dependencies features release verbose;
    };
    regex_syntax_0_4_1_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "regex-syntax";
      version = "0.4.1";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/regex-syntax/0.4.1/download";
        sha256 = "01yrsm68lj86ad1whgg1z95c2pfsvv58fz8qjcgw7mlszc0c08ls";
        name = "regex-syntax-0.4.1.tar.gz";
      };
      inherit dependencies features release verbose;
    };
    thread_local_0_3_4_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "thread_local";
      version = "0.3.4";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/thread_local/0.3.4/download";
        sha256 = "1y6cwyhhx2nkz4b3dziwhqdvgq830z8wjp32b40pjd8r0hxqv2jr";
        name = "thread_local-0.3.4.tar.gz";
      };
      inherit dependencies features release verbose;
    };
    unreachable_1_0_0_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "unreachable";
      version = "1.0.0";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/unreachable/1.0.0/download";
        sha256 = "1am8czbk5wwr25gbp2zr007744fxjshhdqjz9liz7wl4pnv3whcf";
        name = "unreachable-1.0.0.tar.gz";
      };
      inherit dependencies features release verbose;
    };
    utf8_ranges_1_0_0_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "utf8-ranges";
      version = "1.0.0";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/utf8-ranges/1.0.0/download";
        sha256 = "0rzmqprwjv9yp1n0qqgahgm24872x6c0xddfym5pfndy7a36vkn0";
        name = "utf8-ranges-1.0.0.tar.gz";
      };
      inherit dependencies features release verbose;
    };
    void_1_0_2_ = { dependencies?[], features?[] }: mkRustCrate {
      crateName = "void";
      version = "1.0.2";
      src = fetchzip {
        url = "https://crates.io/api/v1/crates/void/1.0.2/download";
        sha256 = "0h1dm0dx8dhf56a83k68mijyxigqhizpskwxfdrs1drwv2cdclv3";
        name = "void-1.0.2.tar.gz";
      };
      inherit dependencies features release verbose;
    };

in
rec {
  aho_corasick_0_6_3 = aho_corasick_0_6_3_ {
    dependencies = [ memchr_1_0_1 ];
  };
  env_logger_0_4_3 = env_logger_0_4_3_ {
    dependencies = [ log_0_3_8 regex_0_2_2 ];
    features = [ "regex" ];
  };
  lazy_static_0_2_8 = lazy_static_0_2_8_ {};
  libc_0_2_29 = libc_0_2_29_ {
    features = [ "use_std" ];
  };
  log_0_3_8 = log_0_3_8_ {
    features = [ "use_std" ];
  };
  memchr_1_0_1 = memchr_1_0_1_ {
    dependencies = [ libc_0_2_29 ];
    features = [ "use_std" ];
  };
  nix_test_0_1_0 = nix_test_0_1_0_ {
    dependencies = [ env_logger_0_4_3 log_0_3_8 ];
  };
  regex_0_2_2 = regex_0_2_2_ {
    dependencies = [ aho_corasick_0_6_3 memchr_1_0_1 regex_syntax_0_4_1 thread_local_0_3_4 utf8_ranges_1_0_0 ];
  };
  regex_syntax_0_4_1 = regex_syntax_0_4_1_ {};
  thread_local_0_3_4 = thread_local_0_3_4_ {
    dependencies = [ lazy_static_0_2_8 unreachable_1_0_0 ];
  };
  unreachable_1_0_0 = unreachable_1_0_0_ {
    dependencies = [ void_1_0_2 ];
  };
  utf8_ranges_1_0_0 = utf8_ranges_1_0_0_ {};
  void_1_0_2 = void_1_0_2_ {
    features = [ "std" ];
  };
}
```
