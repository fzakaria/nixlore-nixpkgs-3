From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trmnlp: init at 0.35.7
Date: Thu, 31 Dec 2026 17:37:12 +0000
Message-ID: <609907.patch.f310148d642a@nixpkgs.nixlore.dev>
In-Reply-To: <609907@nixpkgs.nixlore.dev>
References: <609907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609907/commits/f310148d642ae6f1a02f0ce573bf8a7de82286a6
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trmnlp/Gemfile      |   3 +
 pkgs/by-name/tr/trmnlp/Gemfile.lock | 197 ++++++
 pkgs/by-name/tr/trmnlp/gemset.nix   | 898 ++++++++++++++++++++++++++++
 pkgs/by-name/tr/trmnlp/package.nix  |  75 +++
 4 files changed, 1173 insertions(+)
 create mode 100644 pkgs/by-name/tr/trmnlp/Gemfile
 create mode 100644 pkgs/by-name/tr/trmnlp/Gemfile.lock
 create mode 100644 pkgs/by-name/tr/trmnlp/gemset.nix
 create mode 100644 pkgs/by-name/tr/trmnlp/package.nix

diff --git a/pkgs/by-name/tr/trmnlp/Gemfile b/pkgs/by-name/tr/trmnlp/Gemfile
new file mode 100644
index 000000000000..942dd971fec4
--- /dev/null
+++ b/pkgs/by-name/tr/trmnlp/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org'
+
+gem 'trmnl_preview'
diff --git a/pkgs/by-name/tr/trmnlp/Gemfile.lock b/pkgs/by-name/tr/trmnlp/Gemfile.lock
new file mode 100644
index 000000000000..54b70ffa614f
--- /dev/null
+++ b/pkgs/by-name/tr/trmnlp/Gemfile.lock
@@ -0,0 +1,197 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    activesupport (8.1.4.1)
+      base64
+      bigdecimal
+      concurrent-ruby (~> 1.0, >= 1.3.1)
+      connection_pool (>= 2.2.5)
+      drb
+      i18n (>= 1.6, < 2)
+      json
+      logger (>= 1.4.2)
+      minitest (>= 5.1)
+      securerandom (>= 0.3)
+      tzinfo (~> 2.0, >= 2.0.5)
+      uri (>= 0.13.1)
+    addressable (2.10.0)
+      public_suffix (>= 2.0.2, < 8.0)
+    anonymous_loader (0.1.7)
+      version_gem (~> 1.1, >= 1.1.19)
+    auth-sanitizer (0.2.7)
+      version_gem (~> 1.1, >= 1.1.18)
+    base64 (0.3.0)
+    bigdecimal (4.1.4)
+    capybara (3.40.0)
+      addressable
+      matrix
+      mini_mime (>= 0.1.3)
+      nokogiri (~> 1.11)
+      rack (>= 1.6.0)
+      rack-test (>= 0.6.3)
+      regexp_parser (>= 1.5, < 3.0)
+      xpath (~> 3.2)
+    cgi (0.5.2)
+    chunky_png (1.4.0)
+    concurrent-ruby (1.3.8)
+    connection_pool (3.0.3)
+    crass (1.0.10)
+    csv (3.4.0)
+    diff-lcs (1.6.2)
+    drb (2.3.2)
+    faraday (2.17.0)
+      faraday-net_http (>= 2.0, < 3.6)
+      json
+      logger
+    faraday-multipart (1.2.0)
+      multipart-post (~> 2.0)
+    faraday-net_http (3.5.0)
+      net-http (~> 0.5)
+    filewatcher (3.0.1)
+      logger (~> 1.7)
+      module_methods (~> 1.0)
+    hashie (6.1.0)
+      logger
+    i18n (1.15.2)
+      concurrent-ruby (~> 1.0)
+    json (3.3.2)
+    jwt (3.6.1)
+      base64
+    liquid (5.14.1)
+      bigdecimal
+      strscan (>= 3.1.1)
+    logger (1.7.0)
+    matrix (0.4.3)
+    mini_magick (5.4.2)
+      logger
+    mini_mime (1.1.5)
+    mini_portile2 (2.8.9)
+    minitest (6.1.0)
+      drb (~> 2.0)
+      prism (>= 1.5, < 3)
+    module_methods (1.0.0)
+    multi_xml (0.9.1)
+      bigdecimal (>= 3.1, < 5)
+    multipart-post (2.4.1)
+    mustermann (3.1.1)
+    net-http (0.11.1)
+      net-protocol (>= 0.3.0)
+      uri (>= 0.11.1)
+    net-protocol (0.4.0)
+      timeout
+    nio4r (2.8.1)
+    nokogiri (1.20.0)
+      mini_portile2 (~> 2.8.2)
+      racc (~> 1.4)
+    oauth2 (2.1.0)
+      anonymous_loader (~> 0.1, >= 0.1.5)
+      auth-sanitizer (~> 0.2, >= 0.2.5)
+      faraday (>= 0.17.3, < 4.0)
+      jwt (>= 1.0, < 4.0)
+      logger (~> 1.2)
+      multi_xml (~> 0.5)
+      rack (>= 1.2, < 4)
+      snaky_hash (~> 2.0, >= 2.0.9)
+      version_gem (~> 1.1, >= 1.1.17)
+    oj (3.17.8)
+      bigdecimal (>= 3.0)
+    prism (2.3.0)
+    public_suffix (7.1.0)
+    puma (8.2.1)
+      nio4r (~> 2.0)
+    racc (1.8.1)
+    rack (3.2.9)
+    rack-protection (4.2.2)
+      base64 (>= 0.1.0)
+      logger (>= 1.6.0)
+      rack (>= 3.0.0, < 4)
+    rack-session (2.1.2)
+      base64 (>= 0.1.0)
+      rack (>= 3.0.0)
+    rack-test (2.3.0)
+      rack (>= 1.3)
+    rackup (2.3.1)
+      rack (>= 3)
+    redcarpet (3.6.1)
+    regexp_parser (2.14.2)
+    rexml (3.5.3)
+    rqrcode (3.2.0)
+      chunky_png (~> 1.0)
+      rqrcode_core (~> 2.0)
+    rqrcode_core (2.1.0)
+    rspec-core (3.13.8)
+      rspec-support (~> 3.13.0)
+    rspec-expectations (3.13.7)
+      diff-lcs (>= 1.2.0, < 2.0)
+      rspec-support (~> 3.13.0)
+    rspec-support (3.13.9)
+    rubyzip (3.10.2)
+    securerandom (0.4.1)
+    selenium-webdriver (4.55.0)
+      base64 (~> 0.2)
+      logger (~> 1.4)
+      rubyzip (>= 1.2.2, < 4.0)
+      websocket (~> 1.0)
+    sinatra (4.2.2)
+      logger (>= 1.6.0)
+      mustermann (~> 3.0)
+      rack (>= 3.0.0, < 4)
+      rack-protection (= 4.2.2)
+      rack-session (>= 2.0.0, < 3)
+      tilt (~> 2.0)
+    snaky_hash (2.0.11)
+      hashie (>= 0.1.0, < 7)
+      version_gem (~> 1.1, >= 1.1.18)
+    strscan (3.2.1)
+    thor (1.5.0)
+    tilt (2.10.0)
+    timeout (0.6.1)
+    trmnl-liquid (0.8.2)
+      liquid (~> 5.12)
+      redcarpet (~> 3.6)
+      rqrcode (~> 3.2)
+      tzinfo (~> 2.0)
+    trmnl_preview (0.35.7)
+      activesupport (~> 8.0)
+      capybara (~> 3.40)
+      cgi (~> 0.5)
+      crass (~> 1.0)
+      csv (~> 3.3)
+      faraday (~> 2.1)
+      faraday-multipart (~> 1.1)
+      filewatcher (~> 3.0)
+      mini_magick (~> 5.3)
+      nokogiri (~> 1.18)
+      oauth2 (~> 2.0)
+      oj (~> 3.17)
+      puma (~> 8.0)
+      rackup (~> 2.2)
+      rexml (~> 3.4)
+      rspec-core (~> 3.13)
+      rspec-expectations (~> 3.13)
+      rubyzip (~> 3.3)
+      selenium-webdriver (~> 4.44)
+      sinatra (~> 4.1)
+      thor (~> 1.3)
+      trmnl-liquid (~> 0.8.2)
+      tzinfo-data (~> 1.2025)
+      xdg (~> 10.2)
+    tzinfo (2.0.6)
+      concurrent-ruby (~> 1.0)
+    tzinfo-data (1.2026.6)
+      tzinfo (>= 1.0.0)
+    uri (1.1.4)
+    version_gem (1.1.19)
+    websocket (1.2.11)
+    xdg (10.5.0)
+    xpath (3.2.0)
+      nokogiri (~> 1.8)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  trmnl_preview
+
+BUNDLED WITH
+   2.7.2
diff --git a/pkgs/by-name/tr/trmnlp/gemset.nix b/pkgs/by-name/tr/trmnlp/gemset.nix
new file mode 100644
index 000000000000..2cf8dc071dc2
--- /dev/null
+++ b/pkgs/by-name/tr/trmnlp/gemset.nix
@@ -0,0 +1,898 @@
+{
+  activesupport = {
+    dependencies = [
+      "base64"
+      "bigdecimal"
+      "concurrent-ruby"
+      "connection_pool"
+      "drb"
+      "i18n"
+      "json"
+      "logger"
+      "minitest"
+      "securerandom"
+      "tzinfo"
+      "uri"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1mvy0408pvfs4wx9qvsa7jgaw6l9d0zwg2nvzjhqap563hs4zb0n";
+      type = "gem";
+    };
+    version = "8.1.4.1";
+  };
+  addressable = {
+    dependencies = [ "public_suffix" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qnyv445xndwiks86azzq22pih1b3nlx5q6nbbb1vw5d070bj4sy";
+      type = "gem";
+    };
+    version = "2.10.0";
+  };
+  anonymous_loader = {
+    dependencies = [ "version_gem" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0nx9gx1hfsl16paa6cng6bw1ssr23sfi6zn1370a3zn5h1q7zlz0";
+      type = "gem";
+    };
+    version = "0.1.7";
+  };
+  auth-sanitizer = {
+    dependencies = [ "version_gem" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jdmndf7bm55yxw79ix45vabvl9ivdai9qig1accz5cmcsyvzphh";
+      type = "gem";
+    };
+    version = "0.2.7";
+  };
+  base64 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0yx9yn47a8lkfcjmigk79fykxvr80r4m1i35q82sxzynpbm7lcr7";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
+  bigdecimal = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14z5ral6jibpj9vpwrgbxjji5j7q3iw1imh0hk301lzpq76j6svq";
+      type = "gem";
+    };
+    version = "4.1.4";
+  };
+  capybara = {
+    dependencies = [
+      "addressable"
+      "matrix"
+      "mini_mime"
+      "nokogiri"
+      "rack"
+      "rack-test"
+      "regexp_parser"
+      "xpath"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vxfah83j6zpw3v5hic0j70h519nvmix2hbszmjwm8cfawhagns2";
+      type = "gem";
+    };
+    version = "3.40.0";
+  };
+  cgi = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1fzqwshg1xzbdm97havskfp6wifsgbjii00dzba0y6bih4lk1jk1";
+      type = "gem";
+    };
+    version = "0.5.2";
+  };
+  chunky_png = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1znw5x86hmm9vfhidwdsijz8m38pqgmv98l9ryilvky0aldv7mc9";
+      type = "gem";
+    };
+    version = "1.4.0";
+  };
+  concurrent-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1qfi2ns3zwkgq616fc127xiqhan7g7m7gqpwriwcr34nds1vxwdj";
+      type = "gem";
+    };
+    version = "1.3.8";
+  };
+  connection_pool = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0pnbi727fxfsaxzyjafzyx08w0pgw3fs5s067rsrd4q3w0zfxy70";
+      type = "gem";
+    };
+    version = "3.0.3";
+  };
+  crass = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1w86cc1ipz9hsdlrdba8pm4p1lqy0i8zqlq27bibqppdq96bfr92";
+      type = "gem";
+    };
+    version = "1.0.10";
+  };
+  csv = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ci1g9f0hfibcr3y2gpr5wwailmrp2k0rqczif67qy6w6qsnbxmm";
+      type = "gem";
+    };
+    version = "3.4.0";
+  };
+  diff-lcs = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qlrj2qyysc9avzlr4zs1py3x684hqm61n4czrsk1pyllz5x5q4s";
+      type = "gem";
+    };
+    version = "1.6.2";
+  };
+  drb = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vqqwc4q38dwjpx57kxcsri5gmbvd4q1vdp5mkmkw2jwqbfkbi8l";
+      type = "gem";
+    };
+    version = "2.3.2";
+  };
+  faraday = {
+    dependencies = [
+      "faraday-net_http"
+      "json"
+      "logger"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0788dhywx17mp98vc03iyv928c4jbh5k19zcc70jqi4ipxckn4q3";
+      type = "gem";
+    };
+    version = "2.17.0";
+  };
+  faraday-multipart = {
+    dependencies = [ "multipart-post" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0mzp9rlqiryyi99bm9ii80hfsbbafh9wl8r3c5pif51pd54sk2bx";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  faraday-net_http = {
+    dependencies = [ "net-http" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0difl8kbbhz1pirq8prpv42p0rgqfrrz8gfc93h4wx9q9v1r8w1f";
+      type = "gem";
+    };
+    version = "3.5.0";
+  };
+  filewatcher = {
+    dependencies = [
+      "logger"
+      "module_methods"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0nkzb5sw43y2jfgyx4ch9297a9psbbzyafh5j8izf4piiib1xxdh";
+      type = "gem";
+    };
+    version = "3.0.1";
+  };
+  hashie = {
+    dependencies = [ "logger" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0vdq69kxv9r5lzc36yvp9szvq4v06kw5705fxyxrgiki8m3pp5r1";
+      type = "gem";
+    };
+    version = "6.1.0";
+  };
+  i18n = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1dfikmmd9dllirsfq0kjiyxpmlq0afkxm5sslsr97r9g85ifpy80";
+      type = "gem";
+    };
+    version = "1.15.2";
+  };
+  json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0nbpy5zjskqvrpqwbb3820607608kdv10k9qi55z84i0m179ify0";
+      type = "gem";
+    };
+    version = "3.3.2";
+  };
+  jwt = {
+    dependencies = [ "base64" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00k7vdvwdjcvgc8vc8iynjfib8rz53f7ddjiqzdh1ln72s6qqb7k";
+      type = "gem";
+    };
+    version = "3.6.1";
+  };
+  liquid = {
+    dependencies = [
+      "bigdecimal"
+      "strscan"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0b6l0pani5w5kpa4nwggk2hjd6f1dv6ijwaqjdsncym697qijldp";
+      type = "gem";
+    };
+    version = "5.14.1";
+  };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
+  matrix = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0nscas3a4mmrp1rc07cdjlbbpb2rydkindmbj3v3z5y1viyspmd0";
+      type = "gem";
+    };
+    version = "0.4.3";
+  };
+  mini_magick = {
+    dependencies = [ "logger" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "09lbwpam60jn3flwcp54ilh635h9bqv7fql57camxnw9fk06ib6i";
+      type = "gem";
+    };
+    version = "5.4.2";
+  };
+  mini_mime = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vycif7pjzkr29mfk4dlqv3disc5dn0va04lkwajlpr1wkibg0c6";
+      type = "gem";
+    };
+    version = "1.1.5";
+  };
+  mini_portile2 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "12f2830x7pq3kj0v8nz0zjvaw02sv01bqs1zwdrc04704kwcgmqc";
+      type = "gem";
+    };
+    version = "2.8.9";
+  };
+  minitest = {
+    dependencies = [
+      "drb"
+      "prism"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0vh733a365lw2dpa8zvdmr35715kfrm9hqsli8g67248maakadzz";
+      type = "gem";
+    };
+    version = "6.1.0";
+  };
+  module_methods = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ppcr0mbzhzwqfm0j6g47hsc7nmbxi1259cawvsaghdqaj98mwlj";
+      type = "gem";
+    };
+    version = "1.0.0";
+  };
+  multi_xml = {
+    dependencies = [ "bigdecimal" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0msflv26i6i3jr9w761k4qdl7cp9zbhymjkn57b1w90pkjsndrvw";
+      type = "gem";
+    };
+    version = "0.9.1";
+  };
+  multipart-post = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1a5lrlvmg2kb2dhw3lxcsv6x276bwgsxpnka1752082miqxd0wlq";
+      type = "gem";
+    };
+    version = "2.4.1";
+  };
+  mustermann = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "163i29mdcr1h0nximk3d51a1fgp7vz3sfasn8p1rjm2d4g3p0qac";
+      type = "gem";
+    };
+    version = "3.1.1";
+  };
+  net-http = {
+    dependencies = [
+      "net-protocol"
+      "uri"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0j5c3ac0ixk2zxcm38cq38aq93sa69xl8dgs7sa243128y2lr6rd";
+      type = "gem";
+    };
+    version = "0.11.1";
+  };
+  net-protocol = {
+    dependencies = [ "timeout" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ly8x39gr23blbmfwfyy14lb2v9kg8bj5x0b2r2llyb4dy60rygr";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  nio4r = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "02ap8snpql8c8vfdz1yqyzw6b1v72hbj0x2p768f79bihw871abw";
+      type = "gem";
+    };
+    version = "2.8.1";
+  };
+  nokogiri = {
+    dependencies = [
+      "mini_portile2"
+      "racc"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17pakaajbdf0i17k8kaypjjz7kdig82bz7av0nxz57apfygxzybv";
+      type = "gem";
+    };
+    version = "1.20.0";
+  };
+  oauth2 = {
+    dependencies = [
+      "anonymous_loader"
+      "auth-sanitizer"
+      "faraday"
+      "jwt"
+      "logger"
+      "multi_xml"
+      "rack"
+      "snaky_hash"
+      "version_gem"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dg8xysbxpv5a3xbpzf32agk3ra8x2l58jpglgf1q8qc0d2mm4k9";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  oj = {
+    dependencies = [ "bigdecimal" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01h3fdx98f9m7kvqkgcr4yn8s3cjf8y1fcwcpxmbm718xy9rnbba";
+      type = "gem";
+    };
+    version = "3.17.8";
+  };
+  prism = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1lrsipri53dqk0p6lnfxmanjnxa74fqd6nb70c9sw9w6ziyg04hs";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+  public_suffix = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1fcxszrshl6qw1jgdfk0yf5yrg34ri8gjacznz9ixrshqqbyjp06";
+      type = "gem";
+    };
+    version = "7.1.0";
+  };
+  puma = {
+    dependencies = [ "nio4r" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1c6pzvxf3qgh2gacf33sdwp62lbfph07ccxk0ya0jc9kl8md6zfc";
+      type = "gem";
+    };
+    version = "8.2.1";
+  };
+  racc = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
+      type = "gem";
+    };
+    version = "1.8.1";
+  };
+  rack = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1k0d8vpg160wjnp344wyn3jp70c8paz3nhglrzninihciz8c2dc2";
+      type = "gem";
+    };
+    version = "3.2.9";
+  };
+  rack-protection = {
+    dependencies = [
+      "base64"
+      "logger"
+      "rack"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16as0s0hg7a7mhrcv4dpavawxwdiidbcwlj4ai0l0b26mr6pcx8f";
+      type = "gem";
+    };
+    version = "4.2.2";
+  };
+  rack-session = {
+    dependencies = [
+      "base64"
+      "rack"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1s7zcxlmg88a6dam4aqbgk9xkpy6dkdfqmmcszkkliy3q3w38m2r";
+      type = "gem";
+    };
+    version = "2.1.2";
+  };
+  rack-test = {
+    dependencies = [ "rack" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1s212a39z3v1ksgnhvwddsiq2n7dr4cqvzdnq4pmfb00rivx265i";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+  rackup = {
+    dependencies = [ "rack" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0s48d2a0z5f0cg4npvzznf933vipi6j7gmk16yc913kpadkw4ybc";
+      type = "gem";
+    };
+    version = "2.3.1";
+  };
+  redcarpet = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0iglapqs4av4za9yfaac0lna7s16fq2xn36wpk380m55d8792i6l";
+      type = "gem";
+    };
+    version = "3.6.1";
+  };
+  regexp_parser = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "02ql1qbbpwmfwqw9r859n0dsxxwwa35sn255snjdvv0k9cmqzf54";
+      type = "gem";
+    };
+    version = "2.14.2";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "046mc6rdj80k9zsfhx3yxqmfyvw07iqxll6rynlvic29301wf05s";
+      type = "gem";
+    };
+    version = "3.5.3";
+  };
+  rqrcode = {
+    dependencies = [
+      "chunky_png"
+      "rqrcode_core"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0hlm1cfqs891irh4pl6wynsfm7nh7w7baf0g6cqxfrxvlr64khb4";
+      type = "gem";
+    };
+    version = "3.2.0";
+  };
+  rqrcode_core = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l9hl5nb7jx8sjchsrlv6bk30hywr449ihcdxv2qy6wwz1fvh0zk";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  rspec-core = {
+    dependencies = [ "rspec-support" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1pnjbmg2c2qbplykyy1w8m9cdb9yicjaa99j3x08ap3axxal7336";
+      type = "gem";
+    };
+    version = "3.13.8";
+  };
+  rspec-expectations = {
+    dependencies = [
+      "diff-lcs"
+      "rspec-support"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1j3hhpk22db6k0bprh14hij0fqfikc3xi9az4mv4h820fpvzh9sx";
+      type = "gem";
+    };
+    version = "3.13.7";
+  };
+  rspec-support = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1qck3qwrlm9dl6jcj6v4s7aj0w4hfhgs59lh1q6mwjdmxhcm6awl";
+      type = "gem";
+    };
+    version = "3.13.9";
+  };
+  rubyzip = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1f3j5c9k85iz28z3daza34bjq45jfqhyn18bbzaix1fyjqn5fn7b";
+      type = "gem";
+    };
+    version = "3.10.2";
+  };
+  securerandom = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1cd0iriqfsf1z91qg271sm88xjnfd92b832z49p1nd542ka96lfc";
+      type = "gem";
+    };
+    version = "0.4.1";
+  };
+  selenium-webdriver = {
+    dependencies = [
+      "base64"
+      "logger"
+      "rubyzip"
+      "websocket"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "093iyi1brnxnabh0abwwbqpfy2y8j1q0fm77n0sgn1lfhvyb6vma";
+      type = "gem";
+    };
+    version = "4.55.0";
+  };
+  sinatra = {
+    dependencies = [
+      "logger"
+      "mustermann"
+      "rack"
+      "rack-protection"
+      "rack-session"
+      "tilt"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0bylk92avw7pn2vkmiichv8p0a1zaflrgmd0dynxfrgb033663is";
+      type = "gem";
+    };
+    version = "4.2.2";
+  };
+  snaky_hash = {
+    dependencies = [
+      "hashie"
+      "version_gem"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1wr8scirjm5x09adzhpbwldfwjvi8mfcn93nqi395lb6gqgy8qbn";
+      type = "gem";
+    };
+    version = "2.0.11";
+  };
+  strscan = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "15c8sl3ksch6pqy15palqifvisg6ay3kkqvs44n5vgqx51lwmhac";
+      type = "gem";
+    };
+    version = "3.2.1";
+  };
+  thor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0wsy88vg2mazl039392hqrcwvs5nb9kq8jhhrrclir2px1gybag3";
+      type = "gem";
+    };
+    version = "1.5.0";
+  };
+  tilt = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1xx4pdlf8yqjaffwh465hg9q56a9093ibiyi0l5cgqg7jghk5j5q";
+      type = "gem";
+    };
+    version = "2.10.0";
+  };
+  timeout = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jxcji88mh6xsqz0mfzwnxczpg7cyniph7wpavnavfz7lxl77xbq";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
+  trmnl-liquid = {
+    dependencies = [
+      "liquid"
+      "redcarpet"
+      "rqrcode"
+      "tzinfo"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0cjjn9h8hhj81qs4s02fb0sn83lm763r4dgfxpzjsppdmxsdqixd";
+      type = "gem";
+    };
+    version = "0.8.2";
+  };
+  trmnl_preview = {
+    dependencies = [
+      "activesupport"
+      "capybara"
+      "cgi"
+      "crass"
+      "csv"
+      "faraday"
+      "faraday-multipart"
+      "filewatcher"
+      "mini_magick"
+      "nokogiri"
+      "oauth2"
+      "oj"
+      "puma"
+      "rackup"
+      "rexml"
+      "rspec-core"
+      "rspec-expectations"
+      "rubyzip"
+      "selenium-webdriver"
+      "sinatra"
+      "thor"
+      "trmnl-liquid"
+      "tzinfo-data"
+      "xdg"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1s398awvfqvsl0dzznh8gs2fcng0f5y797f20s4qsp74pl2v1gfc";
+      type = "gem";
+    };
+    version = "0.35.7";
+  };
+  tzinfo = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16w2g84dzaf3z13gxyzlzbf748kylk5bdgg3n1ipvkvvqy685bwd";
+      type = "gem";
+    };
+    version = "2.0.6";
+  };
+  tzinfo-data = {
+    dependencies = [ "tzinfo" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0w4n63aya77a10hxl17my6qjxjr1n3756a2g8vbk0rzjl3as7zgy";
+      type = "gem";
+    };
+    version = "1.2026.6";
+  };
+  uri = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16ahvh0ip9nqmg6vnsbv50pcrkrzyx0wv0z0wql82yfhsjmgrrq6";
+      type = "gem";
+    };
+    version = "1.1.4";
+  };
+  version_gem = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1c2cngp5yc82l3s8skdpirpz77kqypmd0zac2ylnjkli8yakdyln";
+      type = "gem";
+    };
+    version = "1.1.19";
+  };
+  websocket = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dr78vh3ag0d1q5gfd8960g1ca9g6arjd2w54mffid8h4i7agrxp";
+      type = "gem";
+    };
+    version = "1.2.11";
+  };
+  xdg = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0azif9gqyhychm721i5pl7610cw1zm4fgqbs2smvsdkn8z9r302z";
+      type = "gem";
+    };
+    version = "10.5.0";
+  };
+  xpath = {
+    dependencies = [ "nokogiri" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0bh8lk9hvlpn7vmi6h4hkcwjzvs2y0cmkk3yjjdr8fxvj6fsgzbd";
+      type = "gem";
+    };
+    version = "3.2.0";
+  };
+}
diff --git a/pkgs/by-name/tr/trmnlp/package.nix b/pkgs/by-name/tr/trmnlp/package.nix
new file mode 100644
index 000000000000..c5b36aa82437
--- /dev/null
+++ b/pkgs/by-name/tr/trmnlp/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  bundler,
+  bundlerEnv,
+  bundlerUpdateScript,
+  makeBinaryWrapper,
+  ruby_4_0,
+  imagemagick,
+}:
+
+let
+  # The version must be derived from the gemset (like bundler-audit does) so
+  # that passthru.updateScript updates flow through without editing this file:
+  # the gem is `trmnl_preview`, but the package and command are `trmnlp`.
+  version = (import ./gemset.nix).trmnl_preview.version;
+
+  # bundlerApp cannot be used here: its main-gem lookup requires `pname` to name
+  # a gem in the gemset, but the package is `trmnlp` while the gem is
+  # `trmnl_preview`, and bundlerApp accepts no `version` argument to override
+  # the lookup. Use bundlerEnv directly instead.
+  rubyEnv = bundlerEnv {
+    name = "trmnlp-gems-${version}";
+    gemdir = ./.;
+    ruby = ruby_4_0;
+  };
+in
+stdenv.mkDerivation {
+  pname = "trmnlp";
+  inherit version;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  dontUnpack = true;
+
+  # Wrap the binstub in place rather than with `wrapProgram` to prevent the
+  # program from referring to itself as `.trmnlp-wrapped`.
+  installPhase = ''
+    runHook preInstall
+
+    makeBinaryWrapper ${rubyEnv}/bin/trmnlp $out/bin/trmnlp \
+      --prefix PATH : ${lib.makeBinPath [ imagemagick ]}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit rubyEnv;
+    # This gem requires Ruby >= 4.0.
+    updateScript =
+      (bundlerUpdateScript.override {
+        bundler = bundler.override { ruby = ruby_4_0; };
+      })
+        "trmnlp";
+  };
+
+  meta = {
+    description = "Self-hosted web server to develop and preview TRMNL plugins";
+    longDescription = ''
+      trmnlp is a local web server that eases development and sharing of TRMNL
+      plugins. It renders Liquid templates using the TRMNL Design System,
+      watches the filesystem for changes, and can push plugins to a TRMNL
+      device. Rendering previews as PNG images additionally requires a
+      Chromium-based browser and a matching chromedriver on PATH.
+    '';
+    homepage = "https://github.com/usetrmnl/trmnlp";
+    changelog = "https://github.com/usetrmnl/trmnlp/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "trmnlp";
+    maintainers = with lib.maintainers; [ j0hax ];
+    inherit (ruby_4_0.meta) platforms;
+  };
+}
