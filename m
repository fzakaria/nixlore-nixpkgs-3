From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Fri, 23 Aug 2019 04:28:00 +0000
Message-ID: <66540.c524167813@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#issuecomment-524167813
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb Given your concerns about these Debian libraries, I took another look at removing them. I tried replacing the Debian binary of `seadrive-daemon` with the CentOS binary. Looks like the CentOS binary has better compatability with nix libraries :D. `seadrive-daemon` can now run using only nix libraries as dependencies.

There is still a warning when `seadrive-daemon` runs

```
/nix/store/7dsisl4gxr16rfa53k8c2grayzdmqz0w-seadrive-daemon-1.0.7/lib/libcrypto.so.10: no version information available (required by /tmp/result/bin/seadrive)
```

but it doesn't seem to result in any runtime errors. I believe the warning is benign, and caused by a lack of, or difference in, an identifier string in `libcrypto.so.1.0.0`

Also, a happy side effect of switching to the CentOS binary is that `seadrive-daemon` is bumped to version 1.0.7. Apparently CentOS has a newer version than Debian.
