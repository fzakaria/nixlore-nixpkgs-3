From: "socatlolmeow" <socatlolmeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftmusic: 1.7.0 -> 1.8.0
Date: Sun, 27 Dec 2026 13:02:06 +0000
Message-ID: <607686.c8120938612@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686#issuecomment-8120938612
X-GitHub-Login: socatlolmeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227130206.klhcE7Lm61DqVH9m_XMdt8ADjvvbRZBDgi8s65dP65c@z>

this happens because of the config environment, this doesn't happen anywhere else. tests pass on my machine and CI.

```
[99](https://github.com/drift-hq/drift/actions/runs/52007149202/job/160800675643#step:4:200)
     Running `/Users/runner/work/drift/drift/target/debug/build/drift/f070a384adb739fe/out/drift-f070a384adb739fe`

running 180 tests
test app::command::tests::download_commands ... ok
test app::command::tests::layout_command ... ok
test app::command::tests::artist_command ... ok
test app::command::tests::amounts ... ok
test app::command::tests::like_commands ... ok
test app::command::tests::search_variants ... ok
test app::command::tests::playlists ... ok
test app::command::tests::simple_commands ... ok
test app::tests::crossfade::crossfade_overlaps_two_real_songs ... ignored
test app::command::tests::sleep_commands ... ok
test config::keys::tests::custom_replaces_default_keys ... ok
test config::keys::tests::bad_config_is_rejected ... ok
test config::keys::tests::custom_wins_over_other_defaults ... ok
test config::keys::tests::defaults_are_vim ... ok
test config::keys::tests::parsing ... ok
test config::keys::tests::download_bindings ... ok
test config::keys::tests::queue_sidebar_can_be_rebound_or_unbound ... ok
test config::keys::tests::single_string_and_disable ... ok
test config::setup::tests::answers_render_into_a_valid_config ... ok
test config::setup::tests::wrap_breaks_long_words ... ok
test config::setup::tests::default_answers_match_default_config ... ok
test config::tests::artist_section ... ok
test config::tests::audio_roundtrip ... ok
test config::tests::accent_color_parsing ... ok
test config::tests::crossfade_sanitize ... ok
test config::tests::audio_section ... ok
test config::tests::crossfade_section ... ok
test config::tests::default_file_has_the_crossfade_defaults ... ok
test config::tests::default_file_parses_back ... ok
test config::tests::download_directory_paths ... ok
test config::tests::keys_section ... ok
test config::tests::lastfm_roundtrip ... ok
test config::tests::lastfm_section ... ok
test config::tests::layout_setting ... ok
test config::tests::download_directory_roundtrip ... ok
test config::tests::listenbrainz_section ... ok
test config::tests::loading_a_missing_file_does_not_create_it ... ok
test config::tests::sanitize_bad_values ... ok
test data::filter::tests::a_word_does_not_match_across_fields ... ok
test data::filter::tests::blank_text_is_no_filter ... ok
test data::filter::tests::every_word_must_match_in_any_order ... ok
test config::tests::partial_and_empty_files ... ok
test data::filter::tests::matches_substrings_ignoring_case ... ok
test data::filter::tests::missing_album_is_fine ... ok
test data::filter::tests::tracks_match_on_title_artist_and_album ... ok
test data::history::tests::invalid_ids_are_not_recorded ... ok
test data::history::tests::merge_preserves_other_instances_counts ... ok
test data::history::tests::repeated_plays_update_counts_metadata_and_order ... ok
test data::history::tests::ties_use_recency_then_id ... ok
test data::model::tests::artist_names_prefers_structured_list ... ok
test data::model::tests::artist_splitting ... ok
test data::model::tests::artist_splitting_edge_cases ... ok
test data::model::tests::clock_parsing ... ok
test data::model::tests::ids ... ok
test data::session::tests::roundtrip ... ok
test data::session::tests::sanitize_clears_invalid_current_track ... ok
test data::session::tests::sanitize_drops_bad_tracks_and_clamps ... ok
test data::session::tests::sanitize_preserves_current_track_when_dropping_bad_entries ... ok
test data::store::tests::exact_ignores_prefixes ... ok
test data::store::tests::liked_songs_is_listed_first ... ok
test data::store::tests::liking_adds_once_and_unliking_removes ... ok
test data::history::tests::persistence_and_repeated_save_do_not_double_count ... ok
test data::store::tests::merge_keeps_other_instances_changes ... ok
test data::store::tests::local_playlist_sits_after_liked_and_is_never_saved ... ok
test data::store::tests::unliking_without_a_liked_playlist_creates_nothing ... ok
test integrations::discord::tests::long_text_is_truncated_with_ellipsis ... ok
test integrations::discord::tests::missing_album_renders_empty ... ok
test integrations::discord::tests::normal_text_is_unchanged ... ok
test integrations::discord::tests::placeholders_are_filled ... ok
test data::store::tests::save_does_not_overwrite_corrupt_disk_file ... ok
test integrations::discord::tests::short_text_is_padded_to_minimum ... ok
test integrations::discord::tests::truncation_respects_multibyte_characters ... ok
test integrations::discord::tests::unknown_and_unclosed_placeholders_stay ... ok
test integrations::hooks::tests::context_strips_nul_bytes ... ok
test integrations::hooks::tests::every_event_name_parses_back ... ok
test integrations::hooks::tests::expands_known_names_and_keeps_unknown_ones ... ok
test integrations::hooks::tests::parses_event_names ... ok
test integrations::hooks::tests::invalid_hooks_are_dropped_with_a_warning ... ok
test integrations::hooks::tests::subsituted_values_are_not_expand_again ... ok
test integrations::hooks::tests::zero_timeout_mens_no_limit ... ok
test integrations::lastfm::tests::batch_fields_are_indexed ... ok
test integrations::lastfm::tests::error_classification ... ok
test integrations::lastfm::tests::md5_known_vectors ... ok
test integrations::lastfm::tests::md5_padding_boundaries ... ok
test integrations::lastfm::tests::signature_of_a_batch ... ok
test integrations::listenbrainz::tests::now_playing_has_no_timestamp ... ok
test integrations::listenbrainz::tests::optional_fields_are_left_out ... ok
test integrations::listenbrainz::tests::rejection_text_includes_the_reason ... ok
test integrations::listenbrainz::tests::several_listens_are_an_import_in_order ... ok
test integrations::listenbrainz::tests::single_listen_carries_metadata ... ok
test integrations::listenbrainz::tests::status_classification ... ok
test integrations::mpris::imp::tests::maps_events ... ok
test integrations::scrobble::tests::falls_back_to_player_duration ... ok
test integrations::scrobble::tests::idle_tracker_does_nothing ... ok
test integrations::scrobble::tests::listening_threshold ... ok
test integrations::scrobble::tests::pause_and_loading_are_not_counted ... ok
test integrations::scrobble::tests::queue_limits_and_staleness ... ok
test integrations::scrobble::tests::queue_survives_a_restart ... ok
test integrations::scrobble::tests::queue_without_a_max_age_keeps_everything ... ok
test integrations::scrobble::tests::restart_allows_another_scrobble ... ok
test integrations::scrobble::tests::scrobble_uses_primary_artist_and_trims ... ok
test integrations::scrobble::tests::scrobbles_once_at_half_the_track ... ok
test integrations::scrobble::tests::seeking_is_not_listening ... ok
test integrations::scrobble::tests::short_tracks_never_scrobble ... ok
test media::cava::tests::config_requests_raw_ascii_on_stdout ... ok
test media::cava::tests::frame_is_scaled_and_clamped ... ok
test media::cava::tests::junk_is_skipped ... ok
test media::cover::tests::creates_both_graphics_protocols ... ok
test app::tests::playlist_drill_in ... ok
test integrations::hooks::tests::passes_arguments_and_environment ... ok
test media::cover::tests::rejects_cut_off_jpegs ... ok
test media::cover::tests::keeps_dark_art_without_bars ... ok
test media::cover::tests::requires_a_real_image_protocol ... ok
test media::download::tests::deduplicates_and_continues_after_failures ... ok
test media::download::tests::rejects_empty_batches ... ok
test media::download::tests::stops_when_receiver_is_gone ... ok
test media::fade::tests::an_interrupted_fade_continues_from_its_gain ... ok
test media::fade::tests::curve_names_parse ... ok
test media::fade::tests::curves_never_decrease_and_stay_in_range ... ok
test media::fade::tests::equal_power_keeps_the_power_constant ... ok
test media::fade::tests::every_curve_runs_from_silence_to_full ... ok
test media::fade::tests::linear_keeps_the_amplitude_constant ... ok
test media::fade::tests::out_of_range_progress_is_clamped ... ok
test media::fade::tests::ramp_moves_two_real_mpv_volumes ... ignored
test media::local::tests::parses_drift_download_names ... ok
test media::local::tests::parses_plain_names ... ok
test media::local::tests::scans_a_folder ... ok
test media::local::tests::synthetic_ids_are_stable_valid_and_marked ... ok
test media::lyrics::tests::falls_back_to_plain_lyrics ... ok
test media::lyrics::tests::finds_active_line ... ok
test media::lyrics::tests::parses_timestamps_and_skips_metadata ... ok
test media::lyrics::tests::prefers_synced_and_close_duration ... ok
test media::lyrics::tests::progress_stays_in_range ... ok
test media::player::tests::event_parsing ... ok
test media::player::tests::mpv_roundtrip ... ignored
test media::ytdlp::tests::explicit_stream_client_overrides_default ... ok
test media::ytdlp::tests::inflight_claim_is_exclusive ... ok
test media::ytdlp::tests::output_with_timeout_captures_both_streams ... ok
test media::cover::tests::crops_letterboxed_art_to_a_square ... ok
test media::ytdlp::tests::persistent_download_arguments ... ok
test media::ytdlp::tests::persistent_download_rejects_invalid_ids_before_io ... ok
test media::ytdlp::tests::persistent_download_sanitizes_names_and_preserves_ids ... ok
test media::ytdlp::tests::stream_client_argument ... ok
test media::ytdlp::tests::url_cache_honours_ttl ... ok
test media::ytdlp::tests::wait_until_available_at ... ok
test media::ytdlp::tests::ytdl_reason_is_trimmed ... ok
test media::ytmusic::tests::browses_entire_playlist_beyond_old_limits ... ok
test media::ytmusic::tests::date_math ... ok
test media::ytmusic::tests::empty_playlist_pages_can_have_more_songs ... ok
test media::ytmusic::tests::finds_continuation_tokens ... ok
test media::ytmusic::tests::keeps_linked_artist_runs_whole ... ok
test media::ytmusic::tests::parses_album_and_playlist_results ... ok
test media::ytmusic::tests::parses_browse_tracks ... ok
test media::ytmusic::tests::parses_multi_artist_and_type_prefix ... ok
test media::ytmusic::tests::parses_radio_panel ... ok
test media::ytmusic::tests::parses_song_item ... ok
test media::ytmusic::tests::parses_ytdlp_output ... ok
test media::ytmusic::tests::picks_artist_by_name ... ok
test media::ytmusic::tests::playlist_page_errors_are_not_silent_partial_successes ... ok
test media::ytmusic::tests::reads_ytdlp_artists_list ... ok
test media::ytmusic::tests::skips_items_without_video_id ... ok
test ui::tests::active_lyric_gets_fullscreen_spotlight ... ok
test ui::tests::artwork::draw_cover_blocks_uses_quadrants ... ok
test ui::tests::artwork::quadrant_cell_picks_glyph_for_each_corner ... ok
test ui::tests::artwork::truncate_cells_counts_display_width ... ok
test ui::tests::layouts::dock_layout_falls_back_to_player_bar_when_small ... ok
test ui::tests::layouts::dock_layout_shows_list_and_band ... ok
test ui::tests::layouts::dock_layout_survives_any_size ... ok
test media::cover::tests::removes_black_bars_above_and_below_the_art ... ok
test ui::tests::layouts::layout_command_and_key_switch_layouts ... ok
test ui::tests::layouts::panel_footer_shows_status_but_no_mode_or_totals ... ok
test ui::tests::layouts::l_opens_lyrics_panel_in_every_layout ... ok
test ui::tests::layouts::panel_layout_fits_wide_text_and_long_times ... ok
test ui::tests::layouts::panel_layout_is_off_in_fullscreen_lyrics_and_layout_one ... ok
test ui::tests::layouts::panel_layout_shows_every_section ... ok
test media::ytdlp::tests::output_with_timeout_kills_hung_process ... ok
test ui::tests::playlists::liked_songs_show_hearts ... ok
test ui::tests::layouts::ui_options_shape_panel_layouts ... ok
test ui::tests::layouts::panel_layout_survives_any_size ... ok
test ui::tests::playlists::open_playlist_renders ... ok

test result: ok. 177 passed; 0 failed; 3 ignored; 0 measured; 0 filtered out; finished in 1.67s
```
