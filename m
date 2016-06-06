From: "svetlyak40wt" <svetlyak40wt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Mon, 06 Jun 2016 12:24:21 +0000
Message-ID: <12335.c223943786@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-223943786
X-GitHub-Login: svetlyak40wt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue.
Here are some details:

```
[+|art@yd-dev:~/]% env | grep HOME
HOME=/home/art
[+|art@yd-dev:~/]% stat $HOME
  File: ‘/home/art’
  Size: 4096            Blocks: 8          IO Block: 4096   directory
Device: fd01h/64769d    Inode: 131093      Links: 11
Access: (0755/drwxr-xr-x)  Uid: (20364/     art)   Gid: (61119/dpt_bus_dev)
Access: 2016-06-06 15:16:32.271243888 +0300
Modify: 2016-06-06 15:21:57.166440970 +0300
Change: 2016-06-06 15:21:57.166440970 +0300
 Birth: -
[+|art@yd-dev:~/]% cat /etc/passwd | grep art
[+|art@yd-dev:~/]% echo $USER
art
[+|art@yd-dev:~/]% echo $LOGNAME
art
```

I know, our admins use some centralized authentication solution, that is why there isn't my login in the /etc/passwd.
