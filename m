From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog version 6: datadog API keys are not being used/are empty.
Date: Thu, 30 Aug 2018 09:30:00 +0000
Message-ID: <45739.c417254125@nixpkgs.nixlore.dev>
In-Reply-To: <45739@nixpkgs.nixlore.dev>
References: <45739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45739#issuecomment-417254125
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's a gotcha with NixOps `deployments.keys` in general.

I usually handle it like this:

```
  deployment.keys."myservice-password" = {
    text = builtins.readFile ../secrets/myservice-password;
    user = "myserviceuser";
    group = "myservicegroup";
    destDir = "/var/lib/keys"; # this will stay after rebooting
  };
  users.users.myserviceuser.extraGroups = ["keys"];
  systemd.services.myservice = {
    after = ["myservice-password-key.service"];
    wants = ["myservice-password-key.service"];
  };
```
