From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: 1.7.5 -> 1.9.0
Date: Tue, 26 Apr 2016 07:51:13 +0000
Message-ID: <14973.c214658718@nixpkgs.nixlore.dev>
In-Reply-To: <14973@nixpkgs.nixlore.dev>
References: <14973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14973#issuecomment-214658718
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson @joachifm The ci check now failed twice with the same error:

```
curl: (22) The requested URL returned error: 500 Internal Server Error
/nix/store/hs8lf8v9qqfs9m3jqmm97nqg7wg9dqjw-xz-5.2.1/bin/xz: (stdin): File format not recognized
error: unexpected end-of-file
download of â€˜https://cache.nixos.org/nar/1r11s9a025fbv7phbzihxvp5183piflw04hzdy4xwjza903ri7ki.nar.xzâ€™ failed: No such file or directory
could not download â€˜/nix/store/ivrsfvzcl2m5g1nxrgvfhc7d5ss01vmh-isnumber-1.0.0.tgzâ€™ from any binary cache
fetching path â€˜/nix/store/ivrsfvzcl2m5g1nxrgvfhc7d5ss01vmh-isnumber-1.0.0.tgzâ€™ failed with exit code 1
fetching path â€˜/nix/store/4cbax13dg2zmyg7xgjadvxsrbil0lf9q-jsonify-0.0.0.tgzâ€™...
killing process 7446
killing process 7431
killing process 7432
killing process 7441
[31;1merror:[0m some substitutes for the outputs of derivation â€˜/nix/store/h5gyc3f6icqp2jya956smlmrkb2yawrz-isnumber-1.0.0.tgz.drvâ€™ failed (usually happens due to networking issues); try â€˜--fallbackâ€™ to build derivation from source 
```

Is that indeed a networking problem? At least I don't have any other ideas about this. Just odd that it would happen twice in a row.
