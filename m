From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 24.0.6 -> 25.0.0
Date: Thu, 19 Mar 2020 15:20:26 +0000
Message-ID: <82940.c601239283@nixpkgs.nixlore.dev>
In-Reply-To: <82940@nixpkgs.nixlore.dev>
References: <82940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82940#issuecomment-601239283
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, LGTM. Changes:

```
audio-monitoring: Fix Pulse Audio crash
Build: Added BUILD_CAPTIONS to linux build script
CI: Add Cirrus-CI config for FreeBSD builds
CI: Add github workflow to tag merge conflicts
CI: Add libmbedtls-dev
CI: Build CEF on Linux
CI: Don't run clang format on some submodule plugins
CI: Fail osx and linux on build failures. Fix decklink clang-format
CI: Fix case of PlugIns directory
CI: Fix error deleting QT network framework on OSX
CI: Fix framework symlinks when building osx app
CI: Fix mbedtls id in mac deploy script
CI: Fix osx executable path in plist
CI: Fix QtNetwork in Mac packaging script
CI: Fix some macOS build settings
CI: Fix up QT network framework on OSX
CI: Keep artifacts for PRs labelled "Seeking Testers"
CI: macOS use qt 5.14.1
CI: Remove dead PPA to fix Linux build failure
CI: Remove merge conflict bot for now
CI: Remove unused Linux script
CI: Update scripts for reorganized OSX bundle
CI: Use custom macdylibbundler for OSX deps
CI: Use VS 2019 and windows-2019 VM image
CMake: Add check for Win SDK 10.0.18362.0 or above
cmake: Add FindVulkan module
cmake: Compile option to fix libcaption linking
cmake: Copy a few missing dependency files
CMake: Disable incremental linking on Windows
CMake: Enable /OPT:REF for Windows
CMake: Fix build on ppc64
cmake: no -Werror-implicit-function-declaration for C++
CMake: Rquire CMake 3.16
cmake: Use C++17 for compilation
Decklink: Explicit casts for truncation warnings
Decklink: Fix crash when no device selected
decklink: Fix crash when no outputs are available
decklink: Fix formatting
decklink: Log decklink API version on plugin load
decklink-ui: Show the state of outputs in the decklink dialog
deps/media-playback: Don't exit thread on AVERROR_EXIT
deps/media-playback: Don't use interrupt cb for local files
deps/media-playback: Fix buffering/sync issues
deps/media-playback: Fix formatting
deps/media-playback: Simplify seek/time code
deps/obs-scripting: Expose matrix3 & 4 to scripting
deps/obs-scripting: Fix formatting
deps/obs-scripting: Fix incorrect parameter type
docs/sphinx: add media controls
docs/sphinx: Add obs_enum_scenes
docs/sphinx: Add obs_group_from_source
docs/sphinx: add source icon
docs/sphinx: Fix missing parameter in documentation
docs/sphinx: Fix obs_property_list_item_disable entry
docs/sphinx: Fix typo
docs/sphinx: Fix various typos
enc-amf: Update to 2.7.0
enc-amf: Upgrade to v2.6
frontend-plugins: Refactor Decklink out UI
frontend-tools: output timer tab stop order
git: Add VSCode working dir to .gitignore
graphics: libobs-d3d11: Use DXGI_SWAP_EFFECT_FLIP_DISCARD on Windows 10
image-source: Change default size to size of canvas
image-source: Don't use video info for color source size
image-source: Fix color source default size
image-source: Increase slideshow limit to 400MB
libdshowcapture: Update to latest submodule
libobs: Add aarch64 compatibility layer
libobs: Add ability to rotate async sources
libobs: Add basic support for half floats
libobs: Add extra reference when source is displayed
libobs: Add group functions that can signal refresh
libobs: Add gs_begin_frame for duplicators
libobs: Add manual transitioning support (T-bar)
libobs: Add manual transition "torque" support
libobs: Add media control support to backend
libobs: add missing FreeBSD #include to fix build
libobs: add missing virtual key codes for Windows
libobs: Add more X.org / Unix hotkey defines
libobs: Add obs_encoder_scaling_enabled()
libobs: Add obs_scene_find_source_recursive
libobs: Add refresh signal to scenes
libobs: Add support for volume textures
libobs: Add task scheduling features
libobs: Add the ability to make sources obsolete
libobs: Add VIDEO_CS_SRGB enum value
libobs: Add video info to filename formatting
libobs: Build SIMDE on platforms without SSE2
libobs: Check return value from obs_scene_add_internal
libobs: Compare scene/group ids by strcmp
libobs-d3d11: Add GPU driver version to log
libobs-d3d11: Don't allow volume render targets
libobs-d3d11: Enable NV12 for Intel on newer platforms
libobs-d3d11: Fix null input layout rebuild
libobs-d3d11: Increase the frame queue capacity
libobs-d3d11: Log display refresh rates
libobs-d3d11: Log monitor names
libobs-d3d11: Remove "support" for feature level 9.3
libobs-d3d11: Use vendor ID instead of string match
libobs: Do not include unrelated flags in filter check
libobs: Don't render audio if context not initialized
libobs: Don't return false, return NULL
libobs: Don't strip whitespace from config values
libobs: Enable compilation on aarch64
libobs: Export obs_group_from_source
libobs: Find windows version
libobs: Fix another group id comparison
libobs: Fix audio keyframe issue
libobs: Fix audio not playing back with audio lines
libobs: fix building modules once installed
libobs: Fix corrupted pointers when removing properties
libobs: Fix crash when querying versioned id
libobs: Fix groups not being recognized as groups
libobs: Fix Mac linker error
libobs: fix new virtual key codes display
libobs: fix obs_sceneitem_group_XXX_item API
libobs: Fix race condition
libobs: Fix source type versioning system
libobs: Handle empty path in os_get_path_extension
libobs: Handle removed plugins for versioned sources
libobs: Log windows release version
libobs: Make ComPtr header self-sufficient
libobs: Make group subitem add/remove funcs signal refresh
libobs: Null check hotkey device on macos
libobs, obs-x264: Fix compiler warnings
libobs: Only manipulate input source ref counts
libobs-opengl: Don't allow volume render targets
libobs-opengl: Fix Mac VAO created without context
libobs-opengl: Fix missing GL_HALF_FLOAT usages
libobs-opengl: Fix volume texture leak
libobs-opengl: OpenGL thread-safety on Mac
libobs-opengl: Require OpenGL 3.3 instead of 3.2
libobs-opengl: Support BGRA swap chains on Windows
libobs: Pump graphics loop one final time for cleanup
libobs: Pump Win32 messages on the graphics thread
libobs: Remove C99 hacks for older VC++
libobs: Remove legacy libobs data search path
libobs: Remove legacy module search path
libobs: Remove repeated semicolons
libobs: Remove unused variable
libobs: Remove _WIN32 ifdef from enum
libobs: Rename DEPRECATED to OBS_DEPRECATED
libobs: Reset manual state when forcing transition target
libobs: Restore order
libobs: Robust COM initialization
libobs: Send activate and show signals to filters
libobs: Strict objc_msgSend support
libobs: Support device loss registration
libobs/UI: Support monospace font in multiline text property
libobs: Update version to 24.0.5
libobs: Update version to 24.0.6
libobs: Update version to 25.0.0
libobs: Use proper resource paths when running from an OSX bundle
libobs/util: Add dll version compare func
libobs/util: Fix incorrect assertion in darray_insert_array
libobs/util: Retry pipe writes to avoid short-write failures
libobs/util: Use MAX_PATH for absolute path funcs
libobs-winrt: Add module for WinRT functionality
libobs-winrt: Add PCH
libobs-winrt: win-capture: HDC cursor capture for WGC
libobs-winrt: win-capture: Support client area toggle for WGC
librtmp: Allow partial success for mbedtls
linux-capture: Fix bug with xshm input showing multiple 0x0 windows
linux-capture: Fix cursor draw bug when cropping window cap.
linux-v4l2: Add support for controls
linux-v4l2: Mark aarch64 and mips n64 as known platform
linux-v4l2: Use LP64 macro to determine pointer size
mac-capture: Fix redundant call
mac-vth264: Fix encoder list leak
mac-vth264: Manually mark priority bits for frames
Make cert revocation check fails non-fatal on Win
media-playback: Add functions to pause/seek media source
obs-browser: Disable system flash
obs-browser: Enable Linux support
obs-browser: Fix CEF initialization conflict
obs-browser: Fix crash with certain settings combo
obs-browser: Fix crash with replay buffer events
obs-browser: Fix formatting
obs-browser: Update browser to 2.8.0
obs-browser: Update to 2.8.2
obs-ffmpeg: Add media control support
obs-ffmpeg: Add media hotkeys
obs-ffmpeg: Add new ffmpeg-encoded-output
obs-ffmpeg: Enable VAAPI Rate Control
obs-ffmpeg: Expose ffmpeg_data_init and ffmpeg_data_free methods
obs-ffmpeg: Fall back to FFmpeg nvenc if recale active
obs-ffmpeg: Fix some incorrect settings for srt output
obs-ffmpeg: Fix type conversion warning
obs-ffmpeg: Fix VC++ warnings
obs-ffmpeg: Make sure hotkeys are actually pressed
obs-ffmpeg: Mark FFmpeg NVENC as internal
obs-ffmpeg: Remove unexposed vaapi parameters
obs-ffmpeg: use avcodec_find_best_pix_fmt_of_list
obs-ffmpeg: Use av_opt_set on context instead of priv_data
obs-ffmpeg: Use callbacks when starting/ending
obs-ffmpeg: Use vendor and device ID for NVENC blacklist
obs-filters: Add Cube LUT file support
obs-filters: Add Cube LUT samples
obs-filters: Add grayscale LUT image
obs-filters: Add toggle for scroll filter looping
obs-filters: Fix sharpness not being translated
obs-filters: Reload the mask image when file change is detected
obs-filters: Use volume texture for LUT
obs-outputs: Add additional paths for root certificates on Linux
obs-outputs: Enable logging before calling RTMP_Init
obs-outputs: Fix build with older mbedtls versions
obs-outputs: Fix librtmp mbedtls thread safety
obs-outputs: Fix mbedtls use of deprecated functions
obs-outputs: Fix RTMP authentication
obs-outputs: Log FTL during configure
obs-outputs: Properly reset stream count on RTMP_Close
obs-outputs: Remove hard-coded certificate paths on Linux
obs-outputs: Remove server support from librtmp
obs-outputs: Remove unused variable
obs-outputs: Show UI error if the root certs don't load
obs-outputs: Update FTL sdk to latest version
obs-qsv11: Add all TargetUsage values
obs-qsv11: Add platform enums for KBL and ICL
obs-qsv11: Enable option for Custom Quantization Matrix
obs-scripting: Add missing Python imports
obs-scripting: Add Python functions for frontend events
obs-scripting: Fix Python in new MacOS .app bundles
obs-scripting: Fix python lib path on MacOS
obs-scripting: Fix script plugin destination path on MacOS
obs-scripting: Link _obspython as dynamic_lookup on MacOS
obs-scripting: Quiet CMake SWIG warnings
obs-scripting: Update text source IDs
obs-text: add missing locale include to fix build
obs-text: Change default size of text to 256
obs-text: text transform add locale
obs-text: text transform add start case
obs-transitions: Halve stinger padding to 250ms
obs-transitions: Set stinger media source's name
obs-vst: Fix lockup/race on shutdown
obs-vth264: Manually mark priority bits for VideoToolbox frames
README.rst: Add Crowdin progress badge
README.rst: Remove retired CI services
Remove Appveyor
Rename com.obsproject.Studio.desktop to obs.desktop
Revert "graphics: libobs-d3d11: Use DXGI_SWAP_EFFECT_FLIP_DISCARD on Windows 10"
Revert "libobs: Add extra reference when source is displayed"
Revert "libobs: Fix audio keyframe issue"
Revert "libobs: Only manipulate input source ref counts"
Revert "mac-vth264: Manually mark priority bits for frames"
Revert "Rename com.obsproject.Studio.desktop to obs.desktop"
rtmp-services: Add ChathostessModels
rtmp-services: Add getloconow
rtmp-services: Add Konduit.live
rtmp-services: Add Madcat
rtmp-services: Add scenecut=0 to mixer requirements
rtmp-services: Add show-it.tv
rtmp-services: Add Stars.AVN.com streaming service
rtmp-services: Add Uscreen
rtmp-services: Add Whalebone.tv
rtmp-services: Add YouNow service and implement ingest lookup
rtmp-services: Add YouStreamer
rtmp-services: Fix formatting
rtmp-services: Increase FB max bitrate to 6Mbps
rtmp-services: Type check apply_encoder_settings
rtmp-services: Uncanny.gg
rtmp-services: Update/remove services
rtmp-services: Update SermonAudio entry (#2324)
rtmp-services: updating castr.io rtmp ingests
rtmp-stream: Fix comparison between signed and unsigned ints
tests: fix missing parameter when calling obs_display_create
text-freetype2: Change default size of text to 256
UI: Add ability to change projector type
UI: Add ability to lock volume
UI: Add ability to rename filters with F2 (Return on Mac)
UI: Add Active/Inactive status to adv audio props
UI: Add "Active Sources Only" option to adv audio props
UI: Add advanced scene collection importer
UI: Add Chromium-compatible NSApplication subclass
UI: Add copy/paste of multiple selected sources
UI: Add drag and drop for URLs
UI: Add fade to black in studio mode
UI: Add Grid Mode to Scenes Widget
UI: Add missing function declaration
UI: Add option to toggle source icons to View menu
UI: Add option to use percent instead of dB
UI: Add save button next to replay buffer button
UI: Add setThemeID to qt-wrappers
UI: Add setting for Twitch chat add-ons choice
UI: Add source icons
UI: Add Start Streaming settings check on start
UI: Add stats reset hotkey
UI: Add support for Custom Twitch Dashboard Docks
UI: Add system tray icon to indicate when paused
UI: Add t-bar to studio mode
UI: Allow custom browser delete button to fill the cell
UI: Allow rescaling for texture-based encoders
UI: Allow resizing docks when hotkeys are disabled
UI: Allow switch to existing theme to reload
UI: Always prompt when updates are available
UI: Break out the opening of a projector into a slot function
UI: Call setWindowFlags before setupUi
UI: Change advanced networking strings
UI: Change remux file paths to OS style separators
UI: Create an API for opening projector windows
UI: Create UI Validation Helper Class
UI: Default stream / record confirm dialogs to "No"
UI: Delete cookies before connecting account
UI: Display aspect ratios in video settings
UI: Display Sample Rate with proper formatting
UI: Do not disable t-bar
UI: Don't add removed sources when refreshing LoadAudioSources
UI: Don't allow resolutions too large
UI: Don't influence headers with using namespace
UI: Don't modify theme if already set
UI: Don't set audio encoder track index in Adv Output
UI: Dynamically set widget index when renaming sources
UI: Enable BTTV login popup
UI: Ensure OBS launches when theme is missing
UI: Fallback to XGetWMName if XFetchName fails
UI: Fix aspect ratio triggering settings change
UI: Fix audio bitrate not being set in simple mode
UI: Fix audio restart message not hiding
UI: Fix bug in untested/unused function code path
UI: Fix checkable property groups
UI: Fix closing OBS before showing whats new dialog
UI: Fix compilation warning re signed/unsigned
UI: Fix compile issue
UI: Fix compiling error with older QT
UI: Fix desktop entry for GNOME Shell
UI: Fix filter rename crash
UI: Fix importing SL collections with repeated names
UI: Fix Import Profile in Portable Mode
UI: Fix incorrect parameter
UI: Fix incorrect parameter value
UI: Fix invalid escape sequences in regex string
UI: Fix issue with preview projector
UI: Fix locked sources being transformed
UI: Fix main transition being set to the quick one
UI: Fix override transition not working
UI: Fix preview not being disabled when minimized
UI: Fix preview not being re-enabled on maximize
UI: Fix preview scaling on scene collection change
UI: Fix QResizeEvent leaks
UI: Fix Qt 5.14 deprecation warnings
UI: Fix Qt deprecation warnings
UI: Fix scenes as sources for SL import
UI: Fix scene/source list item spacing
UI: Fix source icons being shifted to the right
UI: Fix studio mode transition bugs
UI: Fix swap scene issue with double click mode
UI: Fix table heading visibility in Acri
UI: Fix t-bar not working with transition override
UI: Fix transitions being disabled
UI: Fix transtions not enabled
UI: Fix Twitch panels not using dark first time
UI: Fix windowed multiview title
UI: Fix wrong icon if recording stopped while paused
UI: frontend api "trans. duration changed" event
UI: Halve width of tab in multiline text property
UI: Hide encoder if marked internal
UI: Increment filter name automatically
UI: Lower minimum dock size
UI: Make dropped HTML files use canvas size
UI: Make t-bar smaller
UI: Move OBSBasicSettings to scoped block
UI: Properly inform user if recording path is invalid
UI: Remove dock margins
UI: Remove help icon from Interact titlebars
UI: Remove unused code from visibility item widget
UI: Remove unused variable
UI: Rename deprecated QPalette::ColorRole
UI: Reserve correct number of elements in vector
UI: Restart program when audio/locale changed
UI: Return 0 when launch cancelled or failed
UI: set names on scenes duplicated for Studio Mode
UI: Show help icon for properties with tooltips
UI: Show monitor names for projectors
UI: Show source icons in Advanced Audio Properties
UI: Simplify fullscreen toggle code
UI: Supply Windows manifest file
UI: Support DnD overlay in linuxbrowser
UI: Support Unicode for Windows fullscreen projectors
UI: Switch from RGBA to BGRA swap chain format
UI: Turn off T-bar mode when going out of studio mode
UI: Update Contribute link in about box
UI/updater: Add perms for ALL APPLICATION PACKAGES
UI: Update stream key link for YouStreamer
UI: Upgrade stream key link to button in Wizard
UI: Upgrade stream link hotlink to a button
UI: Use absolute path for portable mode multi check
UI: Use deleteLater() rather than explicit delete
UI: Use input validator on resolution line edit
UI: Use invokeMethod to refresh LoadAudioSources
UI: Use new ffmpeg-encoded-output for non-RTMP urls
UI: Use OBS dock menu instead of Qt dock context menu
UI: Use radio buttons for FLV track selection
UI: Watch for refresh signal in source list
Update translations from Crowdin
vlc-video: Add media control support
win-capture: Add additional exe to window capture blacklist
win-capture: Add 'auto' method to window capture
win-capture: Add support for finding windows via EnumWindows
win-capture: Add Vulkan capture
win-capture: Allow write permission on graphics hook
win-capture: Always copy file when debugging
win-capture: Check hook version before capture init
win-capture: Clean up various VC++ warnings
win-capture: Destroy winrt in graphics thread
win-capture: Disable correct capture method index
win-capture: Faster display / window capture updates
win-capture: Find correct window even if it's minimized
win-capture: Fix format string warning
win-capture: Fix hook collisions with multiple game captures
win-capture: Fix potential crash due to unhandled exceptions
win-capture: Fix rare crash when GL program exits
win-capture: Fix registry lookup bug
win-capture/graphics-hook: Add a bit of logging
win-capture/graphics-hook: Add flog and flog_hr
win-capture/graphics-hook: Don't allow multiple hooks
win-capture/graphics-hook: Fix OBS detection
win-capture/graphics-hook: Fix reacquire bug
win-capture/graphics-hook: Fix wrong HWND
win-capture/graphics-hook: Log vulkan capture dimensions
win-capture/graphics-hook: Make vulkan layer all capital
win-capture/graphics-hook: Refactor mutex check
win-capture/graphics-hook: Separate some debugging stuff
win-capture: Handle NULL VkApplicationInfo
win-capture: Handle vkCreateSwapchainKHR errors
win-capture: Hide settings if Automatic is WGC
win-capture: If elevated, replace HKCU reg entry with HKLM
win-capture: Increment graphics hook version
win-capture, libobs: Show names of displays in Display Capture
win-capture: Move window capture method below window
win-capture: Preserve current window setting
win-capture: Prevent WGC being selected when unavailable
win-capture: Refactor create_hook_info
win-capture: Remove microsoft store from capture blacklist
win-capture: Remove support for feature level 9.3
win-capture: Remove SYNCHRONIZE permission
win-capture: Remove unused variable from D3D12 capture
win-capture: Restore Vulkan 1.1 version hack
win-capture: Set ALL APPLICATION PACKAGES perms if elevated
win-capture: Support VK_FORMAT_A8B8G8R8_UNORM_PACK32
win-capture: Try window handle 0 if actual handle fails
win-capture: Use full app obj name for keepalive mutex
win-capture: Use full DLL path for inject helper
win-capture: Vulkan capture clean-up
win-capture: Vulkan surface refactor
win-capture: Windows Graphics Capture support
win-dshow: Add support for devices that relay rotation
win-dshow: Fix format switching issue
win-dshow: Fix rotation not working in all cases
win-dshow: Fix upside-down RGB DIBs
win-dshow: Support bottom-up DIBs
win-dshow: Suppress MJPEG error spam
win-ivcam: Fix build issue with CMake 3.16
win-wasapi: Log device sample rate when initialized
win-wasapi: Verify and balance CoInitializeEx call
```
