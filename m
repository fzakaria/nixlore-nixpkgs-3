From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: MetadataCheck related build failures
Date: Sun, 27 Dec 2026 11:38:14 +0000
Message-ID: <608011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608011
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227113814.8VDlw7-R8WmJPur0QbFEMAYl-GFmQbUdDbSA4jf98Ps@z>

`pythonMetadataCheckHook` makes packages fail if `pname`/`version` mismatch compared to what is referenced in `.dist-info`. This can be fixed either by:

* correcting our derivation info (which could include moving the package)
* for upstream inconsistencies: create an upstream issue an in the meantime fix it locally with a patch or `substituteInPlace`
* adding `pyprojectVersionPatchHook` (possibly via `python3.pkgs.pyprojectVersionPatchHook`) to `nativeBuildInputs`
* as a last resort, setting `dontCheckPythonMetadata` to `true`

### Name mismatch

- [ ] `aider-chat-with-bedrock`
- [ ] `altdns`
- [ ] `arsenal`
- [ ] `ayatana-webmail`
- [ ] `beancount-ing-diba`
- [ ] `better-adb-sync` #608027
- [ ] `clickable` #608083
- [x] `cmake-format` #607566
- [ ] `cmake-lint`
- [ ] `codechecker`
- [ ] `creds`
- [x] `cyclonedx-python` #608591
- [ ] `das`
- [ ] `deluged`
- [ ] `devede`
- [ ] `dhcpig`
- [ ] `entangled` #605776
- [x] `everest-mons` #607361
- [ ] `flashback`
- [ ] `gam` #606632
- [ ] `gato`
- [ ] `gdtoolkit_3`
- [x] `git-buildpackage` #608132
- [ ] `git-privacy`
- [x] `gitlint` #607565
- [ ] `gpt-cli`
- [ ] `handheld-daemon` #607314
- [x] `headroom` #609028
- [x] `interactive-html-bom` #608016
- [x] `isd` #607351
- [ ] `jelly`
- [x] `jellyfish` #608060
- [ ] `kb`
- [ ] `keeper-commander`
- [ ] `ki-ng`
- [ ] `knockpy`
- [x] `lasuite-docs` https://github.com/NixOS/nixpkgs/pull/608354
- [ ] `lasuite-drive`
- [ ] `lenovo-legion` #608220
- [ ] `lesspass-cli`
- [ ] `lue`
- [ ] `matrix-synapse-plugins.matrix-synapse-mjolnir-antispam`
- [ ] `matrix-synapse-plugins.matrix-synapse-s3-storage-provider`
- [ ] `matrix-synapse-plugins.matrix-synapse-shared-secret-auth`
- [ ] `mcp-reva`
- [x] `mcuboot-imgtool` #608425
- [ ] `mdslides`
- [ ] `minijail-tools`
- [ ] `mkchromecast`
- [ ] `mud`
- [ ] `nagiosPlugins.check_openvpn`
- [ ] `nanovna-saver`
- [ ] `nitrokey-app2`
- [ ] `nox`
- [ ] `nvmet-cli`
- [ ] `onedrivegui`
- [ ] `opcua-client-gui` #608830
- [ ] `ophis`
- [ ] `osc-cli`
- [ ] `penelope`
- [ ] `porting-advisor-for-graviton`
- [x] `pq-cli` #607478
- [ ] `precice-config-visualizer`
- [x] `pyp` #607419
- [x] `pypi-mirror` #608240
- [ ] `pyscan`
- [x] `python3Packages.discogs-client` #607330
- [ ] `python3Packages.django-postgresql-netfields`
- [ ] `python3Packages.dmenu-python`
- [x] `python3Packages.finufft` https://github.com/NixOS/nixpkgs/pull/607325
- [ ] `python3Packages.gdb-pt-dump`
- [ ] `python3Packages.glueviz`
- [ ] `python3Packages.grammalecte`
- [ ] `python3Packages.kbcstorage`
- [ ] `python3Packages.libasyncns`
- [ ] `python3Packages.libsixel`
- [ ] `python3Packages.linode-api` #591465
- [x] `python3Packages.lrcalc-python` #607362
- [ ] `python3Packages.mkdocs-build-plantuml-plugin`
- [ ] `python3Packages.permissionedforms`
- [ ] `python3Packages.pex-entysec`
- [ ] `python3Packages.pijuice`
- [ ] `python3Packages.powerline`
- [ ] `python3Packages.pydigiham`
- [ ] `python3Packages.pysensors`
- [ ] `python3Packages.pytun`
- [ ] `python3Packages.qreactor`
- [x] `python3Packages.remctl` #608362
- [x] `python3Packages.reprshed` https://github.com/NixOS/nixpkgs/pull/608632
- [ ] `python3Packages.rgpio`
- [ ] `python3Packages.seccomp`
- [ ] `python3Packages.simple-websocket-server`
- [ ] `python3Packages.swi-tools`
- [ ] `python3Packages.tcxparser`
- [ ] `python3Packages.tinyobjloader-py`
- [x] `python3Packages.usbtmc` https://github.com/NixOS/nixpkgs/pull/608046
- [ ] `pywalfox-native`
- [x] `q-text-as-data` #608149
- [x] `ranger` #608207
- [ ] `remote-exec` #608038
- [ ] `reproto`
- [x] `rfc-bibtex` #608054
- [x] `rsstail-py` #608386
- [ ] `rubber`
- [x] `rvgl-launcher` #608164
- [x] `sc-controller_1` #607118
- [ ] `see`
- [x] `sherlock` #608465
- [x] `shira` #608184
- [ ] `smbclient-ng`
- [ ] `smoked-salmon`
- [ ] `snapper-gui`
- [ ] `spec-kit`
- [ ] `spoof-mac`
- [ ] `streamdeck-ui`
- [ ] `szurubooru.server`
- [x] `targetcli-fb` #610270
- [ ] `terraform-iam-policy-validator`
- [ ] `timekpr`
- [ ] `timew-sync-client`
- [ ] `tractor`
- [x] `trak` #608072
- [ ] `tuir`
- [ ] `turtle`
- [x] `twitch-chat-downloader` #608094
- [ ] `uchecker`
- [x] `uefi-firmware-parser` #607930
- [ ] `unicode-paracode` #607925 #609031
- [ ] `vimiv-qt`
- [x] `vimPlugins.ranger-nvim` #607165
- [ ] `waagent` #608544
- [ ] `wapiti`
- [ ] `watson`
- [ ] `world-serpant-search`
- [ ] `xxh`
- [ ] `yams`

### Version mismatch or invalid version

- [ ] `awsume` #607941
- [x] `buku` #608405
- [ ] `cavalcade` #609006
- [ ] `crowbar`
- [ ] `depthcharge-tools`
- [ ] `dmensamenu`
- [ ] `eggnog-mapper`
- [ ] `embedxpl`
- [ ] `fluxboxlauncher`
- [ ] `gazelle-origin`
- [ ] `gcp-scanner`
- [ ] `git-of-theseus`
- [ ] `grabserial`
- [ ] `gspeech`
- [ ] `ipgrep`
- [ ] `keepwn`
- [ ] `knowsmore`
- [ ] `koodousfinder`
- [ ] `kube-hunter`
- [ ] `lparchive2epub`
- [ ] `lufus`
- [ ] `markitdown-mcp`
- [ ] `mautrix-googlechat`
- [ ] `mautrix-telegram` #608445
- [ ] `mbuild`
- [ ] `mimeo`
- [ ] `modelscan`
- [ ] `mopidy-ytmusic`
- [ ] `mtkclient` #607437
- [ ] `ntlmrecon`
- [ ] `open-fprintd`
- [ ] `packj`
- [ ] `past-time`
- [ ] `pew`
- [ ] `pinnwand`
- [ ] `play-with-mpv`
- [ ] `prometheus-deluge-exporter`
- [ ] `python3Packages.cocotb`
- [ ] `python3Packages.django-fsm`
- [ ] `python3Packages.dogtail`
- [ ] `python3Packages.dopy`
- [ ] `python3Packages.fordpass`
- [ ] `python3Packages.google-compute-engine`
- [ ] `python3Packages.hydrogram`
- [ ] `python3Packages.kotsu`
- [ ] `python3Packages.lammps`
- [ ] `python3Packages.lomond`
- [ ] `python3Packages.mayavi`
- [ ] `python3Packages.nc-dnsapi`
- [ ] `python3Packages.omorfi`
- [ ] `python3Packages.patrowl4py`
- [ ] `python3Packages.pigpio`
- [ ] `python3Packages.piper-phonemize`
- [ ] `python3Packages.prodict`
- [ ] `python3Packages.proxy-db`
- [ ] `python3Packages.pychannels`
- [ ] `python3Packages.pycoin`
- [ ] `python3Packages.python-editor`
- [ ] `python3Packages.python-xmp-toolkit`
- [ ] `python3Packages.pythonegardia`
- [ ] `python3Packages.pytm`
- [ ] `python3Packages.silver-platter`
- [ ] `python3Packages.tvdb-api`
- [ ] `qnotero`
- [ ] `repren`
- [ ] `rss2email`
- [ ] `sccmhunter`
- [ ] `screenconfig`
- [ ] `smbmap`
- [ ] `subcat`
- [ ] `systemd-wait`
- [ ] `termpdfpy`
- [ ] `terraform-compliance`
- [ ] `tftui`
- [ ] `vanguards`
- [ ] `vidcutter`
- [ ] `vwsfriend`
- [ ] `waypaper`
- [ ] `wsrepl`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608011
