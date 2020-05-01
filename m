From: "alebon" <alebon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP Module Rdkafka
Date: Fri, 01 May 2020 11:32:03 +0000
Message-ID: <86463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86463
X-GitHub-Login: alebon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
_Providing the librdkafka module for php_

I tried to use the existing build suport (https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-pecl.nix) and install the rdkafka module in the same manner. I am still new to nix and couldn't figure out how to make it work in a way so the header files (which are checked/required? during phpize) are not on the path.

I'm not sure if it really needs to be an official package. But would be nice to have some kind of guidance on how to create this kind of packages.

I ended up with the following error and gave up :/:

```
checking for rdkafka support... yes, shared
checking for librdkafka/rdkafka.h" in default path... not found
```

And I used the following package definition:

```
 phpRdkafka = buildPecl {
   version = "3.0.3";
   pname = "rdkafka";

   sha256 = "0lwhdh3nqqgxbm5f6r7661ybigrgi114z6y7l9y9dj25hx27vrii";

   buildInputs = [ pkgs.php72 pkgs.rdkafka ];
   doCheck = false;
   checkTarget = "test";
   checkFlagsArray = ["REPORT_EXIT_STATUS=1" "NO_INTERACTION=1"];
   makeFlags = [ "phpincludedir=$(dev)/include" ];
   outputs = [ "out" "dev" ];
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86463
