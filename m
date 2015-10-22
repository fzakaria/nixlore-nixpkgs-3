From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add services.jenkins.jobBuilder option
Date: Thu, 22 Oct 2015 20:24:35 +0000
Message-ID: <10551.c150346343@nixpkgs.nixlore.dev>
In-Reply-To: <10551@nixpkgs.nixlore.dev>
References: <10551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10551#issuecomment-150346343
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir: Good point.

I went with YAML + JSON strings because that's the (default) JJB interface exposed to users.

Do you suggest to only support nix syntax? I see you named the option "services.jenkins.jobs" in your example, indicating that this is the main interface for job configuration. Seing as there are more than one way to configure jenkins jobs, I went with a less "global" name "services.jenkins.jobBuilder", allowing room for alternative sub-modules.

I guess we can do one of these:
1. only nix
2. add nix, in addition to yaml and json
3. only have yaml and json (native JJB support) and users wanting nix can use builtins.toJSON themself

Thoughts?
