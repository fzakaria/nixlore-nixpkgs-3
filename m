From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wsnsimpy: init at 0.2.5
Date: Mon, 07 Dec 2020 23:51:34 +0000
Message-ID: <75378.c740252248@nixpkgs.nixlore.dev>
In-Reply-To: <75378@nixpkgs.nixlore.dev>
References: <75378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75378#issuecomment-740252248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests are failing:

```
_____________________ [doctest] real-time-simulations.rst ______________________
041    >>>
042    >>> env = simpy.Environment()
043    >>> proc = env.process(example(env))
044    >>> env.run(until=proc)
045    Duration of one simulation time unit: 0.00s
046    >>>
047    >>> import simpy.rt
048    >>> env = simpy.rt.RealtimeEnvironment(factor=0.1)
049    >>> proc = env.process(example(env))
050    >>> env.run(until=proc)
Expected:
Duration of one simulation time unit: 0.10s
Got:
Duration of one simulation time unit: 0.11s
/private/tmp/nix-build-python3.7-simpy-4.0.1.drv-0/simpy-4.0.1/docs/topical_guides/real-time-simulations.rst:50: DocTestFailure
__________________________ test_rt_slow_sim_no_error ___________________________

log = [1]
    def test_rt_slow_sim_no_error(log):
        """Test ignoring slow simulations."""
        start = monotonic()
        env = RealtimeEnvironment(factor=0.05, strict=False)
        env.process(process(env, log, 0.1, 1))

        env.run(2)
        duration = monotonic() - start

>       assert check_duration(duration, 2 * 0.1)
E       assert False
E        +  where False = check_duration(0.2203596250000004, (2 * 0.1))

tests/test_rt.py:81: AssertionError
=============================== warnings summary ===============================
```
