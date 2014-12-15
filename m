From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Mon, 15 Dec 2014 07:03:42 +0000
Message-ID: <5246.c66956420@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-66956420
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one defined in "sal" contains most of the logic for starting a service, but none of the logic for making it secure when we are capable of expressing the need of a new user associated with the service.  The user name is not always something which appear last in a configuration, and as such I do not think it should be a second citizen option.

About user name being second class citizen: in a sense, it is a second
class citizen. It is not something to be reasonably used on all systems.

Maybe this could be handled less radically, but the distinction is
there.

> The other part are the systemd option definitions, why do they have to be out-side the first MongoDB module? I guess I should put mock-up system as part of the module logic … and not as part of any mock-up module.

Well, there will always be modules that can be made to work only inside
NixOS-on-SystemD (most of them are not strictly service modules, but 
still currently implemented as SystemD units).

Either these have to be made pseudo-SAL-services with little plans for
portability and some extra effort to access unportable features in a SAL
compatible way (we need to make it easier to use portable features than
unportable ones for normal services, so access to unportable features
has to come as an afterthought),

Or NixOS will have its own service list with some of the services being
explicitly wrapped from SAL.

(I currently care only about SAL and don't care for NixOS-with-SystemD
anymore, so I have no idea which option is better)
