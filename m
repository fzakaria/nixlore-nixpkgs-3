From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: /var/spool/nginx/proxy_temp/2/03/0000000032" failed (13: Permission denied)
Date: Tue, 16 Aug 2022 03:27:37 +0000
Message-ID: <87698.c1216100365@nixpkgs.nixlore.dev>
In-Reply-To: <87698@nixpkgs.nixlore.dev>
References: <87698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87698#issuecomment-1216100365
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered this issue migrating a server to a new VM by copying the `/srv` and `/etc/nixos` directories into a fresh NixOS install (notably not `/var`). I guess slightly different, as it was `client_body` not `proxy_temp`.

```
[josephlong@xwcl:~]$ nixos-version
22.05.2167.a9f66ae6401 (Quokka)

[josephlong@xwcl:~]$ stat /var/cache/nginx
  File: /var/cache/nginx
  Size: 4096      	Blocks: 8          IO Block: 4096   directory
Device: 253,1	Inode: 131458      Links: 7
Access: (0750/drwxr-x---)  Uid: (   60/   nginx)   Gid: (   60/   nginx)
Access: 2022-08-12 21:04:13.162905502 -0700
Modify: 2022-08-12 22:17:44.262096750 -0700
Change: 2022-08-12 22:17:44.262096750 -0700
 Birth: 2022-08-12 20:38:36.278589420 -0700

[josephlong@xwcl:~]$ stat /var/cache/nginx/client_body/
  File: /var/cache/nginx/client_body/
  Size: 4096      	Blocks: 8          IO Block: 4096   directory
Device: 253,1	Inode: 282049      Links: 2
Access: (0700/drwx------)  Uid: (65534/  nobody)   Gid: (   60/   nginx)
Access: 2022-08-12 22:17:44.262096750 -0700
Modify: 2022-08-12 22:17:44.262096750 -0700
Change: 2022-08-13 00:44:19.766847375 -0700
 Birth: 2022-08-12 22:17:44.262096750 -0700
```
