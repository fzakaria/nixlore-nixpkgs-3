From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System partly frozen
Date: Thu, 07 Nov 2019 16:09:14 +0000
Message-ID: <72984.c551146882@nixpkgs.nixlore.dev>
In-Reply-To: <72984@nixpkgs.nixlore.dev>
References: <72984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72984#issuecomment-551146882
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess would be
* triggered a code path in `elementary-code` that revealed an issue in zeitgeist
```
Nov 07 15:40:55 ethmoid zeitgeist-datah[1433]: zeitgeist-datahub.vala:207: Error during inserting events: GDBus.Error:org.gnome.zeitgeist.EngineError.InvalidArgument: Incomplete event: interpretation, manifestation and actor are required
Nov 07 15:40:55 ethmoid zeitgeist-datah[1433]: zeitgeist-datahub.vala:207: Error during inserting events: GDBus.Error:org.gnome.zeitgeist.EngineError.InvalidArgument: Incomplete event: interpretation, manifestation and actor are required
```
* electron app accessed your gpu causing havoc
```
[1796:1796:1107/154052.311762:ERROR:buffer_manager.cc(488)] [.DisplayCompositor]GL ERROR :GL_INVALID_OPERATION : glBufferData: <- error from previous GL command
```
Anything in `coredumpctl`?
