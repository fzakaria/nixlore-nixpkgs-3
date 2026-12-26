From: "JakeNeau" <JakeNeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fishPlugins.pure
Date: Sat, 26 Dec 2026 21:59:24 +0000
Message-ID: <607789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607789
X-GitHub-Login: JakeNeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Try to build `fish` with `fishPlugins.pure` on unstable with `x86_64-linux`, `aarch64-linux`, or `aarch64-darwin`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358203367

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/9pxq87mkahbzxk0dh2r63q1gqnwpqcds-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
TAP version 13
# /build/source/tests/_pure.test.fish
ok 1 configure: pure_version
ok 2 configure: pure_symbol_prompt
ok 3 configure: pure_symbol_reverse_prompt
ok 4 configure: pure_reverse_prompt_symbol_in_vimode
ok 5 configure: pure_enable_git
ok 6 configure: pure_symbol_git_unpulled_commits
ok 7 configure: pure_symbol_git_unpushed_commits
ok 8 configure: pure_symbol_git_dirty
ok 9 configure: pure_symbol_git_stash
ok 10 configure: pure_show_numbered_git_indicator
ok 11 configure: pure_symbol_title_bar_separator
ok 12 configure: pure_color_primary
ok 13 configure: pure_color_info
ok 14 configure: pure_color_mute
ok 15 configure: pure_color_success
ok 16 configure: pure_color_normal
ok 17 configure: pure_color_danger
ok 18 configure: pure_color_light
ok 19 configure: pure_color_warning
ok 20 configure: pure_color_command_duration
ok 21 configure: pure_color_current_directory
ok 22 configure: pure_color_git_unpushed_commits
ok 23 configure: pure_color_git_unpulled_commits
ok 24 configure: pure_color_git_branch
ok 25 configure: pure_color_git_dirty
ok 26 configure: pure_color_git_stash
ok 27 configure: pure_color_hostname
ok 28 configure: pure_color_at_sign
ok 29 configure: pure_color_username_normal
ok 30 configure: pure_color_username_root
ok 31 configure: pure_color_prompt_on_error
ok 32 configure: pure_color_prompt_on_success
ok 33 configure: pure_show_jobs
ok 34 configure: pure_color_jobs
ok 35 configure: pure_show_system_time
ok 36 configure: pure_color_system_time
ok 37 configure: pure_enable_virtualenv
ok 38 configure: pure_symbol_virtualenv_prefix
ok 39 configure: pure_color_virtualenv
ok 40 configure: pure_enable_aws_profile
ok 41 configure: pure_symbol_aws_profile_prefix
ok 42 configure: pure_color_aws_profile
ok 43 configure: pure_begin_prompt_with_current_directory
ok 44 configure: pure_separate_prompt_on_error
ok 45 configure: pure_show_exit_status
ok 46 configure: pure_convert_exit_status_to_signal
ok 47 configure: pure_symbol_exit_status_prefix
ok 48 configure: pure_symbol_exit_status_separator
ok 49 configure: pure_color_exit_status
ok 50 configure: pure_threshold_command_duration
ok 51 configure: pure_show_subsecond_command_duration
ok 52 configure: pure_color_command_duration
ok 53 configure: pure_check_for_new_release
ok 54 configure: pure_show_prefix_root_prompt
ok 55 configure: pure_symbol_prefix_root_prompt
ok 56 configure: pure_color_prefix_root_prompt
ok 57 configure: pure_show_prefix_private_prompt
ok 58 configure: pure_symbol_prefix_private_prompt
ok 59 configure: pure_color_prefix_private_prompt
ok 60 configure: pure_enable_single_line_prompt
ok 61 configure: pure_enable_container_detection
ok 62 configure: pure_symbol_container_prefix
ok 63 configure: pure_symbol_ssh_prefix
ok 64 configure: pure_enable_k8s
ok 65 configure: pure_symbol_k8s_prefix
ok 66 configure: pure_color_k8s_prefix
ok 67 configure: pure_color_k8s_context
ok 68 configure: pure_color_k8s_namespace
ok 69 configure: pure_truncate_prompt_current_directory_keeps
ok 70 configure: pure_truncate_window_title_current_directory_keeps
ok 71 configure: pure_enable_nixdevshell
ok 72 configure: pure_symbol_nixdevshell_prefix
ok 73 configure: pure_color_nixdevshell_prefix
ok 74 configure: pure_color_nixdevshell_symbol
# /build/source/tests/_pure_check_availability.test.fish
ok 75 _pure_check_availability: output help message when command is missing
ok 76 _pure_check_availability: exit with failure when command is missing
ok 77 _pure_check_availability: exit with success when command is available
# /build/source/tests/_pure_check_for_new_release.test.fish
ok 78 _pure_check_for_new_release: is disabled
ok 79 _pure_check_for_new_release: nothing when same as latest
ok 80 _pure_check_for_new_release: handle unavailable latest release gracefully
ok 81 _pure_check_for_new_release: show fisher command to install when enable
ok 82 _pure_check_for_new_release: extract release version from JSON
# /build/source/tests/_pure_custom_install_location.test.fish
ok 83 init/_pure_install: handler is available with custom install location
ok 84 init/_pure_install: prints installed version without error with custom install location
# /build/source/tests/_pure_detect_container_by_cgroup_method.test.fish
ok 85 _pure_detect_container_by_cgroup_method: false for host OS
ok 86 _pure_detect_container_by_cgroup_method: true for Docker's container
ok 87 _pure_detect_container_by_cgroup_method: true for LXC/LXD's container (using namespace detail)
ok 88 _pure_detect_container_by_cgroup_method: true for LXC/LXD's container (using environment variable)
# /build/source/tests/_pure_detect_container_by_pid_method.test.fish
ok 89 _pure_detect_container_by_pid_method: ignored when /proc/*/scheg is missing
ok 90 _pure_detect_container_by_pid_method: when /proc/*/scheg exists
ok 91 _pure_detect_container_by_pid_method: false when detecting init in /proc/1/sched
ok 92 _pure_detect_container_by_pid_method: false when detecting systemd in /proc/1/sched
ok 93 _pure_detect_container_by_pid_method: false when detecting shepherd in /proc/1/sched
ok 94 _pure_detect_container_by_pid_method: true when 1st process is neither systemd nor init in /proc/1/sched
# /build/source/tests/_pure_format_time.test.fish
ok 95 _pure_format_time: throws error on negative time
ok 96 _pure_format_time: returns nothing if duration is below thresold time
ok 97 _pure_format_time: format 1s to human
ok 98 _pure_format_time: format 1050ms to human (show milliseconds)
ok 99 _pure_format_time: format 60s as a minutes to human
ok 100 _pure_format_time: format 59 minutes to human
ok 101 _pure_format_time: format 60min as an hour to human
ok 102 _pure_format_time: format 23 hours to human
ok 103 _pure_format_time: format 24 hours as a day to human
ok 104 _pure_format_time: format days to human
ok 105 _pure_format_time: format complex duration to human
ok 106 _pure_format_time_subseconds: empty when below threshold
ok 107 _pure_format_time_subseconds: show subsecond when above threshold
ok 108 _pure_format_time_subseconds: keep precision with zero-ending
ok 109 _pure_format_time_subseconds: pad sub-100ms durations with leading zero
ok 110 _pure_format_time_subseconds: pad sub-10ms durations with leading zeros
ok 111 _pure_format_time: format sub-100ms duration to human
ok 112 _pure_format_time: format sub-10ms duration to human
# /build/source/tests/_pure_get_prompt_symbol.test.fish
ok 113 _pure_get_prompt_symbol: get default symbol ❯
ok 114 _pure_get_prompt_symbol: get default symbol ❯ when key binding is default
ok 115 _pure_get_prompt_symbol: get default symbol ❯ when bind mode is default
ok 116 _pure_get_prompt_symbol: get default symbol ❯ when VI key binding and in insert mode
ok 117 _pure_get_prompt_symbol: get default symbol ❯ when VI key binding and in replace mode
ok 118 _pure_get_prompt_symbol: get reverse symbol ❮ when VI key binding and not in insert mode or replace mode
ok 119 _pure_get_prompt_symbol: get reverse symbol ❮ when hybrid key binding and not in insert mode or replace mode
# /build/source/tests/_pure_init.test.fish
ok 120 init: _pure_fresh_session
ok 121 init: VIRTUAL_ENV_DISABLE_PROMPT
# /build/source/tests/_pure_install.test.fish
ok 122 init/_pure_install: handler is available
ok 123 init/_pure_install: prints installed version
ok 124 pure_enable_container_detection: feature is disabled
ok 125 pure_enable_container_detection: feature is enabled
ok 126 _pure_is_inside_container: true for Github Action on Ubuntu
ok 127 _pure_is_inside_container: detect with  variable
ok 128 _pure_is_inside_container: returns false as default behavior
ok 129 _pure_is_inside_container: detect with pid method
ok 130 _pure_is_inside_container: detect with cgroup method
# /build/source/tests/_pure_is_single_line_prompt.test.fish
ok 131 _pure_is_single_line_prompt: fail when unset
ok 132 _pure_is_single_line_prompt: fail when not disable
ok 133 _pure_is_single_line_prompt: succeed when enable
# /build/source/tests/_pure_k8s_context.test.fish
ok 134 _pure_k8s_context: return 'my-context'
ok 135 _pure_k8s_context: call `kubectl config current-context`
# /build/source/tests/_pure_k8s_namespace.test.fish
ok 136 _pure_k8s_namespace: return 'my-namespace'
ok 137 _pure_k8s_namespace: call `kubectl config view…`
ok 138 _pure_k8s_namespace: return 'default' when no namespace is set
# /build/source/tests/_pure_parse_directory.test.fish
ok 139 _pure_parse_directory: returns current directory
ok 140 _pure_parse_directory: replaces $HOME by ~
ok 141 _pure_parse_directory: shortens directory in prompt
ok 142 _pure_parse_directory: shorten current directory
ok 143 _pure_parse_directory: truncate 1, keeps only last directory name from current directory path
ok 144 _pure_parse_directory: truncate n last component from current directory path
ok 145 _pure_parse_directory: truncate 0, keeps full current directory path
# /build/source/tests/_pure_parse_git_branch.test.fish
ok 146 _pure_parse_git_branch: returns current branch
ok 147 _pure_parse_git_branch: returns number of commits behind current branch
# /build/source/tests/_pure_place_iterm2_prompt_mark.test.fish
ok 148 _pure_place_iterm2_prompt_mark: no iterm2 prompt mark when NOT in iTerm
ok 149 _pure_place_iterm2_prompt_mark: shows iterm2 prompt mark in iTerm
# /build/source/tests/_pure_prefix_private_prompt.test.fish
ok 150 _pure_prefix_private_prompt: is empty for normal mode
ok 151 _pure_prefix_private_prompt: is empty for normal mode when variable is not defined
ok 152 _pure_prefix_private_prompt: is shown for private mode
ok 153 _pure_prefix_private_prompt: colorize private prefix symbol
ok 154 _pure_prefix_private_prompt: require flag
# /build/source/tests/_pure_prefix_root_prompt.test.fish
ok 155 _pure_prefix_root_prompt: is empty for unprivileged user
ok 156 _pure_prefix_root_prompt: is shown for `root` user
ok 157 _pure_prefix_root_prompt: colorize root prefix symbol
ok 158 _pure_prefix_root_prompt: require flag
# /build/source/tests/_pure_print_prompt.test.fish
ok 159 _pure_print_prompt: returns nothing when no argument provided
ok 160 _pure_print_prompt: trims prompt left side
ok 161 _pure_print_prompt: ignores color change argument
ok 162 _pure_print_prompt: allow colored argument
ok 163 _pure_print_prompt: multiple arguments
ok 164 _pure_print_prompt: multiple arguments with colors
# /build/source/tests/_pure_print_prompt_rows.test.fish
ok 165 _pure_print_prompt_rows: end with newline by default
ok 166 _pure_print_prompt_rows: end WITHOUT newline when compact-prompt is enable
# /build/source/tests/_pure_prompt.test.fish
ok 167 _pure_prompt: print prompt after succeeding command
ok 168 _pure_prompt: print prompt after failing command
ok 169 _pure_prompt: print root prefix
ok 170 _pure_prompt: print private prefix
ok 171 _pure_prompt: print private prefix as root
ok 172 _pure_prompt: no space before symbol in 2-lines prompt
ok 173 _pure_prompt: space before symbol in 1-line prompt
# /build/source/tests/_pure_prompt_aws_profile.test.fish
ok 174 _pure_prompt_aws_profile: ensure default behaviour has no error
ok 175 _pure_prompt_aws_profile: ensure default behaviour print nothing when no AWS variables
ok 176 _pure_prompt_aws_profile: print AWS_VAULT when present
ok 177 _pure_prompt_aws_profile: print AWS_PROFILE when present
ok 178 _pure_prompt_aws_profile: print only AWS_VAULT when vault and profile are present
# /build/source/tests/_pure_prompt_beginning.test.fish
ok 179 _pure_prompt_beginning: clear line before printing prompt
# /build/source/tests/_pure_prompt_command_duration.test.fish
ok 180 _pure_prompt_command_duration: hide command duration when it's zero
ok 181 _pure_prompt_command_duration: displays command duration when non-zero
ok 182 _pure_prompt_command_duration: displays command duration with ms when non-zero
ok 183 _pure_prompt_command_duration: displays sub-100ms duration with leading zero
# /build/source/tests/_pure_prompt_container.test.fish
ok 184 _pure_prompt_container: displays 'user@hostname' when inside container
ok 185 _pure_prompt_container: displays container prefix when inside container
ok 186 _pure_prompt_container: print nothing when outside a container
ok 187 _pure_prompt_container: check is inside a container
# /build/source/tests/_pure_prompt_current_folder.test.fish
ok 188 _pure_prompt_current_folder: fails if no argument given
ok 189 _pure_prompt_current_folder: returns current folder
# /build/source/tests/_pure_prompt_ending.test.fish
ok 190 _pure_prompt_ending: reset color to normal
# /build/source/tests/_pure_prompt_exit_status.test.fish
ok 191 _pure_prompt_exit_status: single zero status. no output
ok 192 _pure_prompt_exit_status: single non-zero status. has output
ok 193 _pure_prompt_exit_status: pipeline with all zero statuses. no output
ok 194 _pure_prompt_exit_status: pipeline with non-zero statuses, last status is zero. no output
ok 195 _pure_prompt_exit_status: pipeline with non-zero statuses, last status is non-zero. shows all statuses
ok 196 _pure_prompt_exit_status: single signal and conversion disabled. shows status as number
ok 197 _pure_prompt_exit_status: pipeline with a mix of everything, conversion disabled, last status is a signal. shows all as numbers
ok 198 _pure_prompt_exit_status: pipeline with a mix of everything, conversion enabled, last status is a signal. shows mix of numbers and signal names
ok 199 _pure_prompt_exit_status: pipeline of the first 15 signals, conversion enabled. shows all as (non-macOS) signal names
# /build/source/tests/_pure_prompt_first_line.test.fish
ok 200 _pure_prompt_first_line: print current directory, git, user@hostname (ssh-only), command duration
ok 201 _pure_prompt_first_line: print user@hostname (ssh-only), current directory, git, command duration
ok 202 _pure_prompt_first_line: show kubernetes context and namespace
# /build/source/tests/_pure_prompt_git.test.fish
ok 203 _pure_prompt_git: fails when git is missing
ok 204 _pure_prompt_git: ignores directory that are not git repository
ok 205 _pure_prompt_git: activates on git repository
ok 206 _pure_prompt_git: activates on dirty repository
ok 207 _pure_prompt_git: activates on repository with upstream changes
ok 208 _pure_prompt_git: returns an  string when pure_enable_git is false
# /build/source/tests/_pure_prompt_git_branch.test.fish
ok 209 _pure_prompt_git_branch: show branch name
ok 210 _pure_prompt_git_branch: colorize branch name
# /build/source/tests/_pure_prompt_git_dirty.test.fish
ok 211 _pure_prompt_git_dirty: empty repo is not marked as dirty
ok 212 _pure_prompt_git_dirty: untracked files in empty repo marked as dirty
ok 213 _pure_prompt_git_dirty: staged files in empty repo marked as dirty
ok 214 _pure_prompt_git_dirty: clean is not marked as dirty
ok 215 _pure_prompt_git_dirty: untracked files mark git repo as dirty
ok 216 _pure_prompt_git_dirty: staged files mark git repo as dirty
ok 217 _pure_prompt_git_dirty: symbol is colorized
# /build/source/tests/_pure_prompt_git_pending_commits.test.fish
ok 218 _pure_prompt_git_pending_commits: print nothing when no upstream repo
ok 219 _pure_prompt_git_pending_commits: show arrow UP when branch is AHEAD of upstream (need git push)
ok 220 _pure_prompt_git_pending_commits: when enabled, show number of commits we need to PUSH to upstream next to arrow UP symbol
ok 221 _pure_prompt_git_pending_commits: show arrow DOWN when branch is BEHIND upstream (need git pull)
ok 222 _pure_prompt_git_pending_commits: show number of commits we need to PULL from upstream next to arrow DOWN symbol
warning: You appear to have cloned an empty repository.
ok 223 _pure_prompt_git_pending_commits: empty repo don't throw error
ok 224 _pure_prompt_git_pending_commits: unborn branch tracking a non-empty upstream don't throw error
ok 225 _pure_prompt_git_pending_commits: symbol is colorized
# /build/source/tests/_pure_prompt_git_stash.test.fish
ok 226 _pure_prompt_git_stash: no indicator when no stash
ok 227 _pure_prompt_git_stash: stashing file shows indicator
ok 228 _pure_prompt_git_stash: show number of stash entries next to indicator
ok 229 _pure_prompt_git_stash: symbol is colorized
# /build/source/tests/_pure_prompt_jobs.test.fish
ok 230 _pure_prompt_jobs: no jobs indicator when there are no jobs
ok 231 _pure_prompt_jobs: displays number of jobs in prompt
ok 232 _pure_prompt_jobs: colorize jobs
# /build/source/tests/_pure_prompt_k8s.test.fish
ok 233 _pure_prompt_k8s: ensure default behaviour has no error
ok 234 _pure_prompt_k8s: ensure default behaviour print nothing
ok 235 _pure_prompt_k8s: print kubernetes context and namespace when present
ok 236 _pure_prompt_k8s: print nothing when context is not set
ok 237 _pure_prompt_k8s: print default when namespace is not set
# /build/source/tests/_pure_prompt_new_line.test.fish
ok 238 _pure_prompt_new_line: print prompt with newline for existing session
ok 239 _pure_prompt_new_line: print prompt without newline for new session
ok 240 _pure_prompt_new_line: print prompt without newline when single line prompt is enabled
ok 241 _pure_prompt_new_line: print prompt with newline for existing session
ok 242 _pure_prompt_new_line: clean prompt and print prompt with newline for existing session
ok 243 _pure_prompt_new_line: clean prompt and print prompt with newline for existing session
# /build/source/tests/_pure_prompt_nixdevshell.test.fish
ok 244 _pure_prompt_nixdevshell: ensure default behaviour has no error
ok 245 _pure_prompt_nixdevshell: ensure default behaviour print nothing
ok 246 _pure_prompt_nixdevshell: hide prompt outside nix dev shell
ok 247 _pure_prompt_nixdevshell: show prompt and status inside nix dev shell
# /build/source/tests/_pure_prompt_ssh.test.fish
ok 248 _pure_prompt_ssh: hide 'user@hostname' when working locally
ok 249 _pure_prompt_ssh: displays 'user@hostname' when on SSH connection (based on $hostname variable)
ok 250 _pure_prompt_ssh: displays ssh prefix when SSH connection detected
# /build/source/tests/_pure_prompt_symbol.test.fish
ok 251 _pure_prompt_symbol: colorizes prompt in green when last command succeed
ok 252 _pure_prompt_symbol: colorizes prompt in red when last command failed
ok 253 _pure_prompt_symbol: add a magenta prompt when pure_separate_prompt_on_error is enable and last command failed
# /build/source/tests/_pure_prompt_system_time.test.fish
ok 254 _pure_prompt_system_time: no system time when disable
ok 255 _pure_prompt_system_time: displays system time when enable
ok 256 _pure_prompt_system_time: displays 12hr system time when pure_system_time_format set to 12hr
ok 257 _pure_prompt_system_time: displays 24hr system time when pure_system_time_format set to default
# /build/source/tests/_pure_prompt_transient.test.fish
ok 258 _pure_prompt_transient: shows prompt symbol when last command succeed
ok 259 _pure_prompt_transient: shows prompt symbol in red when last command failed
ok 260 _pure_prompt_transient: shows prompt symbol along with private prompt symbol when last command succeed in private mode
ok 261 _pure_prompt_transient: shows prompt symbol in red along with private prompt symbol when last command failed in private mode
# /build/source/tests/_pure_prompt_vimode.test.fish
ok 262 _pure_prompt_vimode: hides vimode prompt by default
ok 263 _pure_prompt_vimode: show reverse prompt symbol when enable
not ok 264 _pure_prompt_vimode: show vi_mode when reverse prompt symbol is disable (for ≥v3.3.0)
  ---
    operator: =
    expected: \e\[31\;1m\[N\]\ \e\[m\ 
    actual: \e\[31\;1m\[N\]\e\[m\ 
    at: /build/source/tests/_pure_prompt_vimode.test.fish:42
  ...
# /build/source/tests/_pure_prompt_virtualenv.test.fish
ok 265 _pure_prompt_virtualenv: hide virtualenv prompt when not activated
ok 266 _pure_prompt_virtualenv: hide virtualenv prompt when env variable is absent
ok 267 _pure_prompt_virtualenv: displays virtualenv directory prompt
ok 268 _pure_prompt_virtualenv: displays VIRTUAL_ENV_PROMPT value when set
ok 269 _pure_prompt_virtualenv: displays virtualenv symbol prefix
ok 270 _pure_prompt_virtualenv: displays symbol prefix with VIRTUAL_ENV_PROMPT
ok 271 _pure_prompt_virtualenv: hides Conda virtualenv prompt when not activated
ok 272 _pure_prompt_virtualenv: displays Conda virtualenv directory prompt
ok 273 _pure_prompt_virtualenv: displays virtualenv symbol prefix
# /build/source/tests/_pure_set_color.test.fish
ok 274 _pure_set_color: set using a named color
ok 275 _pure_set_color: empty value do not colorize
ok 276 _pure_set_color: resolve variable value
# /build/source/tests/_pure_set_default.test.fish
ok 277 _pure_set_default: set value when variable doesn't exist on any scope
ok 278 _pure_set_default: ignore value when variable already declared on UNIVERSAL scope
ok 279 _pure_set_default: set value when declared on UNIVERSAL scope but is an empty string (i.e. prevent empty colors)
ok 280 _pure_set_default: ignore value when variable already declared on GLOBAL scope
ok 281 _pure_set_default: ignore value when declared on GLOBAL scope but is an empty string (i.e. prevent empty colors)
# /build/source/tests/_pure_string_width.test.fish
ok 282 _pure_string_width: measure empty string
ok 283 _pure_string_width: measure raw string
ok 284 _pure_string_width: measure ANSI-colored string
ok 285 _pure_string_width: measure raw UTF-8 string
ok 286 _pure_string_width: measure ANSI-colored UTF-8 string
ok 287 _pure_string_width: accept double dash in string
# /build/source/tests/_pure_update.test.fish
ok 288 init/_pure_update: handler is available
ok 289 init/_pure_update: prints version update
ok 290 init/_pure_update: prints link to release notes
Updating: ❯❮❯ pure 1.0.0 → 2.0.0
	  📖 release notes: https://github.com/pure-fish/pure/releases/tag/v2.0.0
ok 291 init/_pure_update: `_pure_update` run when `_pure_init_update` event is emitted
# /build/source/tests/_pure_user_at_host.test.fish
ok 292 _pure_user_at_host: standard user
ok 293 _pure_user_at_host: root user
ok 294 _pure_user_at_host: colorize for normal user
ok 295 _pure_user_at_host: colorize for root user
# /build/source/tests/fish_mode_prompt.test.fish
ok 296 fish_mode_prompt: succeed
ok 297 fish_mode_prompt: returns nothing
# /build/source/tests/fish_prompt.test.fish
ok 298 fish_prompt: succeed
ok 299 fish_prompt: print segments
ok 300 fish_prompt: change with exit status
ok 301 fish_prompt: disable _pure_fresh_session
ok 302 fish_prompt: use 2-lines prompt by default
ok 303 fish_prompt: use 1-line compact-prompt
ok 304 fish_prompt: normal prompt when transient mode is disabled (single line)
ok 305 fish_prompt: normal prompt when transient mode is disabled (multi lines)
ok 306 fish_prompt: does not call _pure_prompt when transient mode is disabled
ok 307 fish_prompt: does not call _pure_prompt_transient when transient mode is disabled
ok 308 fish_prompt: shows transient prompt (simplified symbol only)
ok 309 fish_prompt: call _pure_prompt_transient when transient mode is enabled
ok 310 fish_prompt: does not call _pure_prompt when transient mode is enabled
ok 311 fish_prompt: normal prompt when transient mode is disabled (single line)
# /build/source/tests/fish_title.test.fish
ok 312 fish_title: contains current directory and previous command
ok 313 fish_title: contains current directory with an *empty* previous command
ok 314 fish_title: contains current path without a previous command
ok 315 fish_title: contains shorten (1) current path
ok 316 fish_title: contains shorten (2) current path
# /build/source/tests/pure_tools_githooks.test.fish
ok 317 _pure_tools_githooks_sanitize_branch: replaces slash with hyphen
ok 318 _pure_tools_githooks_sanitize_branch: removes invalid characters
ok 319 _pure_tools_githooks_get_new_version_line: updates version with branch suffix
ok 320 _pure_tools_githooks_get_new_version_line: preserves base version when updating
ok 321 _pure_tools_githooks_get_new_version_line: ignores non-version lines
ok 322 pure_tools_githooks_update_version_file: updates version in actual file
ok 323 pure_tools_githooks_update_version_file: handles non-existent file gracefully
ok 324 _pure_tools_githooks_get_new_version_line: works with master branch
# /build/source/tests/pure_tools_versions-compare.test.fish
ok 325 fish_version_below: fails on itself
ok 326 fish_version_below: succeed when FISH_VERSION is lower
ok 327 fish_version_below: fails when FISH_VERSION is higher
ok 328 fish_version_at_least: succeed on itself
ok 329 fish_version_at_least: fails when FISH_VERSION is lower
ok 330 fish_version_at_least: succeed when FISH_VERSION is higher

1..330
# pass 329
# fail 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.71, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607789
