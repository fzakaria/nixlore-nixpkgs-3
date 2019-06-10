From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Mon, 10 Jun 2019 22:42:25 +0000
Message-ID: <62933.c500620859@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500620859
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC we now don't really need to separate `.out` and `.drivers`, as package closures should only refer to the libglvnd stubs.  We indirect some paths through `${libglvnd.driverLink}` as well, and `dlopen()` cases would be likely suspects for that.  (I haven't really thought about these ATM.)
