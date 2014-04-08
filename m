From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old PostgreSQL installations no longer work
Date: Tue, 08 Apr 2014 08:42:09 +0000
Message-ID: <2097.c39824518@nixpkgs.nixlore.dev>
In-Reply-To: <2097@nixpkgs.nixlore.dev>
References: <2097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39824518
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The major problem i see here is running pre and post start scripts as root
by default and maintaining dual behaviour. I need some help implementing
`systemd.services.createDirs`, so we have single behaviour no matter if
services are running as root or not.
On Apr 8, 2014 10:20 AM, "Pablo Costa" notifications@github.com wrote:

> On 5 April 2014 21:19, Domen Kožar notifications@github.com wrote:
>
> > You probably mean createuser postgres --superuser followed by ALTER
> > DATABASE <name> TO OWNER postgres?
> >
> > This would have to be done just for databases (other objects?) whose owner
> > is 'root'. My databases are not usually owned by 'postgres' or 'root',
> > except for internal stuff e.g. templates.
>
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39822675
> .
