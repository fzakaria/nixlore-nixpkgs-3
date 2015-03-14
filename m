From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: OpenGL seems to have been accidentally broken
Date: Sat, 14 Mar 2015 22:20:45 +0000
Message-ID: <6812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6812
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that commit e01cd8f214644f5e0fb877965c3344d6aceaec9b broke all games due to removing the related setting of LD_LIBRARY_PATH. I have tested that function is restored by adding this like (without the `:/lib:/lib32:/lib64`):

```
export LD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6812
