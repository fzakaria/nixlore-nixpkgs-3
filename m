From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-ocl is broken (hardware.opengl.extraOptions = [ intel-ocl ] )
Date: Thu, 04 Jan 2018 23:38:40 +0000
Message-ID: <31557.c355430726@nixpkgs.nixlore.dev>
In-Reply-To: <31557@nixpkgs.nixlore.dev>
References: <31557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31557#issuecomment-355430726
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. Apparently this problem is common among many Intel RPMs - see https://bugzilla.redhat.com/show_bug.cgi?id=1514190. It looks like most people solve it by adding `--nosignature` to the `rpm` command line, which doesn't sound ideal.

I'll look into it further, but since these are closed-source RPMs the above might be the only option here.

FYI if you mention the package maintainers' Github username(s) in the issue description or a comment, they'll get an email notification, which may prompt a faster response.
