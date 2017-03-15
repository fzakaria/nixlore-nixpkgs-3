From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.11.0 -> 0.11.3
Date: Wed, 15 Mar 2017 21:59:13 +0000
Message-ID: <23898.c286892930@nixpkgs.nixlore.dev>
In-Reply-To: <23898@nixpkgs.nixlore.dev>
References: <23898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23898#issuecomment-286892930
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:
````
Error:
/tmp/nix-build-pony-stable-2016-10-10.drv-0/pony-stable-fdefa26fed93f4ff81c323f29abd47813c515703-src/stable/main.pony:67:9: argument not a subtype of parameter
        ["env", "PONYPATH="+ponypath].append(rest), env~exitcode()
        ^
    Info:
    /nix/store/zc000mvg5vvwsgm4m3vidfnlj6c2w3sc-ponyc-0.11.1/lib/pony/0.11.1/packages/builtin/array.pony:266:3: None val is not a subtype of Array[String val] box
      fun ref append(seq: (ReadSeq[A] & ReadElement[A^]), offset: USize = 0,
      ^
Error:
/tmp/nix-build-pony-stable-2016-10-10.drv-0/pony-stable-fdefa26fed93f4ff81c323f29abd47813c515703-src/stable/shell.pony:30:30: argument not a subtype of parameter
    "'" + arg.clone().replace("'", "'\\''") + "'"
                             ^
    Info:
    /nix/store/zc000mvg5vvwsgm4m3vidfnlj6c2w3sc-ponyc-0.11.1/lib/pony/0.11.1/packages/builtin/string.pony:928:68: USize val is not a subtype of String box
      fun ref replace(from: String box, to: String box, n: USize = 0): USize =>
                                                                       ^
make: *** [Makefile:15: bin/stable] Error 255
builder for ‘/nix/store/81qyaxgkbx73grwvp582la7dbjb3s64h-pony-stable-2016-10-10.drv’ failed with exit code 2
````
