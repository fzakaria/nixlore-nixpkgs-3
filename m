From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] ski: init at 0.7.12
Date: Sun, 06 Dec 2026 19:12:15 +0000
Message-ID: <581531.c7463154993@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531#issuecomment-7463154993
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206191215.JOmCqaI5hTMNmuaBaJyrMZfGUOe2A6JcxO1cUcZLokw@z>

Oddly enough I got this  when running `nixos-rebuild switch` on a config that contains this version of ski. I tried twice with same result each time:

```
building '/nix/store/3kna5z2i4n0d4nmc4gln769phl9q95kn-ski-0.7.6.drv'...
error: Cannot build '/nix/store/3kna5z2i4n0d4nmc4gln769phl9q95kn-ski-0.7.6.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/3pk92n3ybijc2zvxqmfybdfmgg8zpa2k-ski-0.7.6
       Last 25 log lines:
       > test fs::engine::tests::jobs_for_one_disk_take_turns_and_other_disks_overlap ... ok
       > test thumbs::tests::a_changed_file_is_drawn_again_even_when_its_old_preview_is_loaded ... ok
       > test thumbs::tests::drop_shuts_down_when_result_channel_is_full ... ok
       > test thumbs::tests::texture_budget_evicts_off_screen_entries_of_the_active_folder ... ok
       > test ui::icon_style::tests::pixel_sprites_keep_what_makes_a_logo ... ok
       > test fs::engine::tests::a_cancelled_queued_job_never_starts_and_start_now_jumps_the_queue ... ok
       > test app::tests::parked_tabs_and_search_results_follow_the_disk ... ok
       > test clipboard::tests::a_silent_clipboard_owner_does_not_hang_the_read ... ok
       > test app::tests::changes_made_outside_reach_the_listing ... ok
       >
       > failures:
       >
       > ---- settings_watch::tests::watches_settings_and_pins_independently stdout ----
       >
       > thread 'settings_watch::tests::watches_settings_and_pins_independently' (12509) panicked at src/settings_watch.rs:162:9:
       > assertion failed: !watch.settings_changed()
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     settings_watch::tests::watches_settings_and_pins_independently
       >
       > test result: FAILED. 266 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.68s
       >
       > error: test failed, to rerun pass `--bin ski`
       For full logs, run:
         nix log /nix/store/3kna5z2i4n0d4nmc4gln769phl9q95kn-ski-0.7.6.drv
```

But if I pre-build (nix build .#ski) in my fork of nixpkgs, and then I update my config as above, everything passes.
