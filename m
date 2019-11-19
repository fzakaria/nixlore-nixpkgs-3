From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] wxGTK: use GTK 3 by default
Date: Tue, 19 Nov 2019 06:07:23 +0000
Message-ID: <73145.c555348935@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145#issuecomment-555348935
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i switched my branch to lopsided's, rebased on nixos-unstable and tried to execute the rebuild packages via nix-review

109 rebuild
aegisub audacity boinc bossa cl couchdb couchdb2 cubicsdr curaByDagoma cura_stable cuter diff-pdf digikam displaycal dvdstyler ejabberd elixir elixir_1_5 elixir_1_6 elixir_1_7 elixir_1_8 erlang erlangR18 erlangR19 erlangR20 erlangR21 erlang_javac erlang_odbc erlang_odbc_javac far2l filezilla fityk flamerobin gnss-sdr gnuradio gr-ais gr-gsm gr-limesdr gr-nacl gr-osmosdr gr-rds gnuradio-with-packages golly gqrx grass hugin inspectrum kicad kicad-with-packages3d lenmus limesuite loxodo lutris lutris-free mercury metamorphose2 mmex notmuch-bower odamex opencpn perl528Packages.AlienWxWidgets perl528Packages.Wx perl528Packages.WxGLCanvas perl530Packages.AlienWxWidgets perl530Packages.Wx perl530Packages.WxGLCanvas playonlinux plover.stable poedit printrun prusa-slicer pwsafe python27Packages.pyspread python27Packages.robotframework-ride python27Packages.runsnakerun python27Packages.wxPython qradiolink rabbitmq-server radiotray-ng rebar rebar3 relxExe rtl_433 saga scyther sdrangel slade slic3r soapysdr-with-plugins torchat treesheets truecrypt tsung urh welle-io wings winpdb winusb wxGTK30 wxGTK31 wxSVG wxhexeditor wxmaxima wxsqlite3 wxsqliteplus xchm xylib yaws zeroad

28 with file chooser / GSettings-schema crash
aegisub audacity bossa displaycal dvdstyler filezilla fityk golly hugin kicad lenmus limesuite loxodo metamorphose2 mmex opencpn plover pwsafe python27Packages.runsnakerun saga scyther slic3r treesheets winpdb wxmaxima xchm xylib zeroad

4 with the gtk2 file chooser?
digikam qradiolink sdrangel urh

5 fail with "no module"
no module named wx:
curaByDagorna playonlinux torchat
no module named gtk:
gnuradio-companion
no module named _multiarray_umath:
cura

5 seem to work
far2l lutris poedit slade wxsqliteplus

3 seem to work due to not using/needing a file chooser
boinc welle-io radiotray-ng

3 seem messed up without this PR as well
notmuch-bower odamex flamerobin

4 unchanged build failures unrelated to this PR
electricsheep pcsx2 salut_a_toi sasview

the rest i couldn't test on their own
couchdb couchdb2 cubicsdr cuter diff-pdf ejabberd elixir* erlang* gnss-sdr gr-* gqrx grass inspectrum mercury perl5* printrun prusa-slicer python27* rabbitmq-server rebar rebar3 relxExe rtl_433 soapysdr-with-plugins truecrypt tsung wings winusb wxGTK3* wxSVG wxhexeditor wxsqlite3 yaws

@worldofpeace since most of the packages using wxGTK30 with gtk3 seem to be affected, is there a more systemic way to treat this rather than to patch each of them?
