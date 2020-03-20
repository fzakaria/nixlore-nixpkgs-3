From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Fri, 20 Mar 2020 17:59:00 +0000
Message-ID: <50455.c601836816@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-601836816
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of rebooting, the next person to run into this should probably try:

```
systemctl --user list-units ssh-agent.service
```
to see what state is in when broken. It can probably be started or enabled or whatever with systemctl.
