From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.13.4 -> 0.14.1
Date: Sat, 19 Dec 2026 10:07:01 +0000
Message-ID: <604020.c7865127049@nixpkgs.nixlore.dev>
In-Reply-To: <604020@nixpkgs.nixlore.dev>
References: <604020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604020#issuecomment-7865127049
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test issue in the dependency:
```
python3.13-pydantic-monty-client> ______________________________ test_parallel_exec ______________________________
  python3.13-pydantic-monty-client> 
  python3.13-pydantic-monty-client>     def test_parallel_exec():
  python3.13-pydantic-monty-client>         """Run code in one session, run it in parallel sessions, check that parallel
  python3.13-pydantic-monty-client>         execution is not much slower (i.e. workers genuinely run concurrently)."""
  python3.13-pydantic-monty-client>         code = """
  python3.13-pydantic-monty-client>     x = 0
  python3.13-pydantic-monty-client>     for i in range(200_000):
  python3.13-pydantic-monty-client>         x += 1
  python3.13-pydantic-monty-client>     x
  python3.13-pydantic-monty-client>     """
  python3.13-pydantic-monty-client>         # min_processes pre-spawns the workers so the parallel phase isn't
  python3.13-pydantic-monty-client>         # measuring process startup
  python3.13-pydantic-monty-client>         with Monty(min_processes=THREADS) as pool:
  python3.13-pydantic-monty-client>     
  python3.13-pydantic-monty-client>             def run() -> Any:
  python3.13-pydantic-monty-client>                 with pool.checkout() as session:
  python3.13-pydantic-monty-client>                     return session.feed_run(code)
  python3.13-pydantic-monty-client>     
  python3.13-pydantic-monty-client>             start = time.perf_counter()
  python3.13-pydantic-monty-client>             assert run() == 200_000
  python3.13-pydantic-monty-client>             diff = time.perf_counter() - start
  python3.13-pydantic-monty-client>     
  python3.13-pydantic-monty-client>             results, diff_parallel = run_in_threads(run)
  python3.13-pydantic-monty-client>             assert results == [200_000] * THREADS
  python3.13-pydantic-monty-client>             # check that running in parallel 4 times is less than 1.5x slower than running once
  python3.13-pydantic-monty-client>             time_multiple = diff_parallel / diff
  python3.13-pydantic-monty-client> >           assert time_multiple < 1.5, 'Execution should not be slower in parallel'
  python3.13-pydantic-monty-client> E           AssertionError: Execution should not be slower in parallel
  python3.13-pydantic-monty-client> E           assert 1.6693269984110939 < 1.5

```
