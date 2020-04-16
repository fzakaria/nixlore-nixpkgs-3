From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 16 Apr 2020 14:48:33 +0000
Message-ID: <82920.c614700427@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-614700427
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So… this might be a weird one, and might not fit into this PR (we're still hoping to get it merged ASAP, after all). But there are applications for having some values in (primarily) `config.js` be somewhat dynamic, rather than hard-coded. I'd considered the idea to have some server-side application handle the request for `config.js`, but then I realised it is a pure Javascript file, not a JSON file. What if it were possible to add custom JS to the end of the generated `config.js` file?

This is not entirely theoretical, either. As an example, I would like to be able to host Jitsi on multiple hostnames, and add something like `config.bosh = "//" + window.location.hostname + "/http-bind"` in order to avoid CORS issues.

Another potential use-case would be to set `deploymentInfo` if you have a setup with octo enabled, so as to detect which region the user is in and make sure it gets assigned to a bridge close to them.

I acknowledge this might be a little bit ridiculous, but at the same time I think it would be an okay solution. Making the config available to some other process to do this server-side seems a lot more complicated.

EDIT: After looking a little further, it turns out Jitsi already has this behaviour built-in for bosh. `bosh = "/http-bind";` might be a more sensible default than `bosh = "//${cfg.hostName}/http-bind";`.

The point still stands for stuff like `deploymentInfo` though.
