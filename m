From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtkit: add patch from debian to remove ControlGroup stanza
Date: Wed, 05 Oct 2016 15:16:59 +0000
Message-ID: <19250.c251705607@nixpkgs.nixlore.dev>
In-Reply-To: <19250@nixpkgs.nixlore.dev>
References: <19250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19250#issuecomment-251705607
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 05.10.16 12:11, Jörg Thalheim (joerg@higgsboson.tk) wrote:

> Systemd >= 205 do not have this directive anymore.

Thanks! Applied!

And yes, this is the right fix. THe issue got fixed differently in the
meantime: the various distros do not enable the RT feature of the
"cpu" cgroup controller in the kernel anymore, hence the issue goes
away.

Thanks!

Lennart

## 

Lennart Poettering, Red Hat
