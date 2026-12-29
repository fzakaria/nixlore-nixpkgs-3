From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftmusic: 1.7.0 -> 1.8.0
Date: Tue, 29 Dec 2026 20:19:38 +0000
Message-ID: <607686.c8198663767@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686#issuecomment-8198663767
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229201938.Ui3Myd62kLsmW4IweQfsxWHLPpr1_s1y4rKPRgnod-k@z>

> > I'm hitting a test failure that might be related to the discussion above but unfortunately I haven't had the energy to get into why that happens, just gonna post the log:
>
> >
>
> > ```
> 
> > driftmusic> test ui::tests::layouts::panel_layout_survives_any_size ... ok
> 
> > driftmusic> test integrations::hooks::tests::passes_arguments_and_environment ... ok
> 
> > driftmusic> test ui::tests::playlists::open_playlist_renders ... ok
> 
> > driftmusic> test media::cover::tests::keeps_dark_art_without_bars ... ok
> 
> > driftmusic> test data::history::tests::persistence_and_repeated_save_do_not_double_count ... ok
> 
> > driftmusic> test media::ytdlp::tests::output_with_timeout_kills_hung_process ... ok
> 
> > driftmusic> test app::tests::playlist_drill_in ... FAILED
> 
> > driftmusic> failures:
> 
> > driftmusic> ---- app::tests::playlist_drill_in stdout ----
> 
> > driftmusic> thread '<unnamed>' (2965) panicked at /build/driftmusic-1.8.0-vendor/source-registry-0/souvlaki-0.9.3/src/platform/mpris/zbus.rs:100:22:
> 
> > driftmusic> called `Result::unwrap()` on an `Err` value: Connection(Os { code: 2, kind: NotFound, message: "No such file or directory" }, Address { guid: None, transport: Unix(Unix { path: File("/run/user/1000/bus") }) })
> 
> > driftmusic> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> 
> > driftmusic> thread 'app::tests::playlist_drill_in' (2955) panicked at src/app/tests/mod.rs:143:5:
> 
> > driftmusic> assertion failed: saved.contains("aaaaaaaaaaa") && !saved.contains("bbbbbbbbbbb")
> 
> > driftmusic> failures:
> 
> > driftmusic>     app::tests::playlist_drill_in
> 
> > driftmusic> test result: FAILED. 176 passed; 1 failed; 3 ignored; 0 measured; 0 filtered out; finished in 0.27s
> 
> > driftmusic> error: test failed, to rerun pass `--bin drift`
> 
> > ```
>
>
>
> I already explained this error, quote:
>
> "this happens because of the config environment, this doesn't happen anywhere else. tests pass on my machine and CI. everything is functional and works with no issues. as said, the CI passes with all tests pass."

Did `dontUseCargoParallelTests=true` not fix it? I don't see it in the diff and I don't have equipment to test it right now. I think that the suggestion of a race condition could make sense considering it works under a different configuration environment.
