From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make /var/lib/postfix world-readable
Date: Wed, 20 Jan 2016 13:23:09 +0000
Message-ID: <12459.c173201919@nixpkgs.nixlore.dev>
In-Reply-To: <12459@nixpkgs.nixlore.dev>
References: <12459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12459#issuecomment-173201919
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Jan 20, 2016 at 05:08:20AM -0800, Nikolay Amiantov wrote:

> One more thing that comes to mind -- I don't see any way 
> by which Postfix would know to use our `postdrop` group.
> What permissions and owning group do
> `/var/lib/postfix/queue/{public,maildrop}` have in the end?

It have in the end following results:

```
[avn@bulldozer:pts/1]~/nixos/nixpkgs% ls -la /var/lib/postfix/queue                                                                                                            ~/nixos/nixpkgs
total 0
0 drwxr-xr-x 1 root    postdrop 166 Jun  1  2015 ./
0 drwxr-xr-x 1 root    root      26 Jan 20 14:51 ../
0 drwx------ 1 postfix postdrop   0 Jan 20 14:56 active/
0 drwx------ 1 postfix postdrop   0 Jun  1  2015 bounce/
0 drwx------ 1 postfix postdrop   0 Jun  1  2015 corrupt/
0 drwx------ 1 postfix postdrop  32 Nov  2 00:58 defer/
0 drwx------ 1 postfix postdrop  32 Nov  2 00:58 deferred/
0 drwx------ 1 postfix postdrop  60 Oct 17 22:04 flush/
0 drwx------ 1 postfix postdrop   0 Jun  1  2015 hold/
0 drwx------ 1 postfix postdrop   0 Jan 20 14:56 incoming/
0 drwx-wx--- 1 postfix postdrop   0 Jan 20 14:56 maildrop/
0 drwxr-xr-x 1 root    postdrop 160 Jan 20 14:51 pid/
0 drwx------ 1 postfix postdrop 212 Jan 20 14:51 private/
0 drwx--x--- 1 postfix postdrop  54 Jan 20 14:51 public/
0 drwx------ 1 postfix postdrop   0 Jun  1  2015 saved/
0 drwx------ 1 postfix postdrop   0 Jun  1  2015 trace/
```

post-install have inside code like:

```
group=$(postconf -h setsid_group)
```

so it know group from our configs
