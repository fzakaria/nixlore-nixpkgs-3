From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium not starting up since latest kernel update
Date: Mon, 12 Jan 2015 17:51:38 +0000
Message-ID: <5730.c69612583@nixpkgs.nixlore.dev>
In-Reply-To: <5730@nixpkgs.nixlore.dev>
References: <5730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5730#issuecomment-69612583
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This corresponds to the following code in our sandbox patch (`pkgs/applications/networking/browsers/chromium/source/sandbox_userns_36.patch`):

``` C
136 +      snprintf(buf, sizeof(buf), "/proc/%d/gid_map", pid);
137 +      map_fd = open(buf, O_RDWR);
138 +      DPCHECK(map_fd >= 0);
139 +      snprintf(buf, sizeof(buf), "0 %d 1", getegid());
140 +      map_len = strlen(buf);
141 +      if (write(map_fd, buf, map_len) != map_len) {
142 +        RAW_LOG(WARNING, "Can't write to gid_map.");
143 +      }
```
