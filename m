From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add jenkins continuous integration server and user.
Date: Thu, 06 Mar 2014 00:35:12 +0000
Message-ID: <1831.c36812479@nixpkgs.nixlore.dev>
In-Reply-To: <1831@nixpkgs.nixlore.dev>
References: <1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1831#issuecomment-36812479
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch includes a "services.jenkins.user" property that works the same as the nginx one.

I originally tried to extend the default jenkins user in another module like so:

```
users.extraUsers.jenkins.extraGroups = ["vboxusers"];
```

Thinking this would append to the extraGroups of the jenkins user already defined in the jenkins module. However, this did not work: The activation script created the jenkins user twice: First according to the attributes in the jenkins module; Next according to the attribute above. This did not result in a working system. Which lead to this design.

That was well before the recent changes to how the users and groups are managed. Now when I try the code above things work as expected. Cool!

Once I find the time I'll remove those options from users.jenkins.
