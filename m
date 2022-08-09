From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for Package: 'jdownloader'
Date: Tue, 09 Aug 2022 22:37:15 +0000
Message-ID: <41321.c1209961225@nixpkgs.nixlore.dev>
In-Reply-To: <41321@nixpkgs.nixlore.dev>
References: <41321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41321#issuecomment-1209961225
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > command `java -jar JDownloader.jar` successfully launches it on nixos.
> 
> now jdownloader has access to your clipboard, screen, files, ... it's a security risk, as jdownloader is closed source, while being advertised as "open source"
> 
> better security: [docker](https://nixos.wiki/wiki/Docker) + jdownloader + vnc webinterface = https://hub.docker.com/r/jlesage/jdownloader-2/
> 
> > `docker pull jlesage/jdownloader-2`
> > `docker run -d --name=jdownloader-2 -p 5800:5800 -v /docker/appdata/jdownloader-2:/config:rw -v $HOME/Downloads/jd:/output:rw jlesage/jdownloader-2`
> > `xdg-open http://localhost:5800/`
> 
> shell: `docker exec -it jdownloader-2 sh`
> 
> i use `$HOME/Downloads/jd` so that jdownloader cannot see files in my `$HOME/Downloads`
> 
> > vnc webinterface
> 
> or use the official webinterface at [my.jdownloader.org](https://my.jdownloader.org/) you will need the [my jdownloader browser extension](https://my.jdownloader.org/apps/) to solve captchas

But it is open source? The source is on SVN and it's licensed as GPL. https://beta.jdownloader.org/developmentquicktutorial
