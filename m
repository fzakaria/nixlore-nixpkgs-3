From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Fri, 10 Apr 2020 22:24:18 +0000
Message-ID: <84139.c612244445@nixpkgs.nixlore.dev>
In-Reply-To: <84139@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#issuecomment-612244445
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu Can't we combine this with the existing `gitlab-runner` module.

Both modules have some features the other one is missing. Here is a short list of what I think those are.

**`gitlab-runner-multi`**

- multiple services
- declartive
- automatic registration 🍾 

**`gitlab-runner`**

- runner executable can be selected via `services.gitlab-runner.package` attribute
- graceful termination where it can configured how long gitlab-runner should wait till jobs get killed if the runner service is stoped (e.g machine shutdown/reboot).
- allows changing the working directory
- better module name

My proposal would be:
1. Replace the current module with this one but keeping all the [currently supported options](https://nixos.org/nixos/options.html#gitlab-runner).
2. Add the `.services` attribute as proposed here to `gitlab-runner`
3. Allow `.configFile` to override the config. I think that would cover most usecases of the current module.
4. Deprecate `.configOptions`
5. Maybe rename `packages` to `extraPackages` as proposed here.

What do you think?

I think it would be better to have only one gitlab-runner module in nixpkgs.
