From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate away from outdated vala versions
Date: Tue, 19 Dec 2017 07:15:02 +0000
Message-ID: <32800.c352659428@nixpkgs.nixlore.dev>
In-Reply-To: <32800@nixpkgs.nixlore.dev>
References: <32800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32800#issuecomment-352659428
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened a [pull request](https://github.com/NixOS/nixpkgs/pull/32833) fixing this.

- `vala_0_23`:
    - [x] `ccnet`
    - [ ] `finalterm` also builds with 0.26, unmaintained there is also a fork but it does not [build](https://github.com/jtojnar/nixpkgs/tree/finalterm)
    - [x] `giv`
    - [x] `gmpc`
    - [x] `libappindicator`
    - [x] `libindicate`
    - [x] `libosinfo`
    - [ ] `libunity` also builds with 0.26, hideously outdated
    - [ ] `midori` also builds with 0.34
    - [x] `seafile-shared`
    - [ ] `synapse` also builds with 0.34
- `vala_0_26`:
    - [ ] `vanubi` also builds with 0.28
- `vala_0_28`:
    - [x] `shotwell`
    - [x] `valum`
- `vala_0_34`:
    - [x] `deepin-terminal`
    - [x] `gencfsm`
    - [x] `libskk`

So now we have

* `vala_0_26`:
    * `finalterm`
    * `libunity`
* `vala_0_28`:
    * `vanubi`
* `vala_0_34`:
    * `midori`
    * `synapse`

allowing us to drop `vala_0_23`.

If we want to get rid of more, we can move all of them to `vala_0_26`.
