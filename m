From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Tue, 05 Mar 2019 19:33:28 +0000
Message-ID: <56904.c469826747@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-469826747
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this becomes important: The kernel was updated from 4.14.102 to 4.14.104. The kernel log can be shown with this:

```
# in the kernel repository
$ git remote add stable git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
$ git fetch stable linux-4.14.y
$ git log --oneline 5461ace2e2f7..30921fc1e5fc
```

Lets just hope the bug is in nixpkgs/nixos.

---

My system configuration changed slighly between my last generation and my problematic one, but I only removed xfce4 stuff because I switched back to i3. So nothing too crazy. And the journal does not show anything xfce-specific as far as I can tell.
