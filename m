From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouthd consumes 60% CPU on one core
Date: Sat, 12 Oct 2019 18:14:45 +0000
Message-ID: <71034.c541349051@nixpkgs.nixlore.dev>
In-Reply-To: <71034@nixpkgs.nixlore.dev>
References: <71034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71034#issuecomment-541349051
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning I've been running this with plymouth and haven't noticed such an issue. 
And I think we have something similar going on with lightdm as well. 

Not sure if I'll have time to get through this though, as I haven't noticed the issue.
But as far as I can tell the plymouth bits in the service definition make sense and are used upstream.

I'm thinking, shouldn't have `@lymouthd --mode=boot --pid-file=/run/plymouth/pid --attach-to-session` been ended? Probably should look at the plymouth documentation and how it should interact with GDM.
