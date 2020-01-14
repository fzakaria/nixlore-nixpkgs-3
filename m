From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Tue, 14 Jan 2020 18:04:32 +0000
Message-ID: <63103.c574300163@nixpkgs.nixlore.dev>
In-Reply-To: <63103@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#issuecomment-574300163
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to say I got the most wonderful error message from a Nix evaluation today:

    trace: warning: In file [...]/packet-spot-buildkite-agent/network.nix
    a list is being assigned to the option config.programs.ssh.knownHosts.
    This will soon be an error as type loaOf is deprecated.
    See https://git.io/fj2zm for more information.
    Do
      programs.ssh.knownHosts =
        { flexo.gsc.io = {...}; }
    instead of
      programs.ssh.knownHosts =
        [ { hostNames = [ "flexo.gsc.io" "r13y.com" "147.75.105.137" ]; ...} ]

This error message:

✔️ is specific: "a list is being assigned to the option config.programs.ssh.knownHosts"

✔️ tells me where to go for more information: https://git.io/fj2zm

✔️ tells me where the violation is: `.../packet-spot-buildkite-agent/network.nix`

✔️ **SHOWS** me the code which is wrong:

          programs.ssh.knownHosts =
            [ { hostNames = [ "flexo.gsc.io" "r13y.com" "147.75.105.137" ]; ...} ]
            
✔️ ***AND** tells me the solution*:

          programs.ssh.knownHosts =
            { flexo.gsc.io = {...}; }


This is incredible, and ticks the main three boxes of good errors:

1. What is the problem?
2. Why did it happen?
3. How do I fix it?

Way to go everyone, this is a massive step forward for our community and I am completely floored and delighted. Thank you.
