From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 15:51:04 +0000
Message-ID: <67357.rc317365882@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317243370@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317243370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317365882
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  qtlibs = [
> +    qtbase qtwebsockets qtmultimedia wrapQtAppsHook
> +  ];
> +  fftwlibs = [
> +    fftw fftwFloat fftwLongDouble fftwSinglePrec
> +  ];
> +
> +  codec2 = stdenv.mkDerivation {

My guess is codec2 not being at the right version and some .h files missing
```
/build/source/plugins/channelrx/demodfreedv/freedvdemod.cpp: In member function 'void FreeDVDemod::FreeDVStats::collect(freedv*)':
/build/source/plugins/channelrx/demodfreedv/freedvdemod.cpp:80:26: error: 'struct MODEM_STATS' has no member named 'sync_metric'
     m_syncMetric = stats.sync_metric;
                          ^~~~~~~~~~~
/build/source/plugins/channelrx/demodfreedv/freedvdemod.cpp: In member function 'void FreeDVDemod::applyFreeDVMode(FreeDVDemodSettings::FreeDVMode)':
/build/source/plugins/channelrx/demodfreedv/freedvdemod.cpp:629:9: error: 'freedv_set_ext_vco' was not declared in this scope
         freedv_set_ext_vco(m_freeDV, 0);
         ^~~~~~~~~~~~~~~~~~
/build/source/plugins/channelrx/demodfreedv/freedvdemod.cpp:629:9: note: suggested alternative: 'freedv_set_tx_bpf'
         freedv_set_ext_vco(m_freeDV, 0);
         ^~~~~~~~~~~~~~~~~~
         freedv_set_tx_bpf
/build/source/plugins/channelrx/demodfreedv/freedvdemod.cpp:639:18: error: 'freedv_get_modem_symbol_rate' was not declared in this scope
         int Rs = freedv_get_modem_symbol_rate(m_freeDV);
                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/plugins/channelrx/demodfreedv/freedvdemod.cpp:639:18: note: suggested alternative: 'freedv_get_modem_sample_rate'
         int Rs = freedv_get_modem_symbol_rate(m_freeDV);
                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
                  freedv_get_modem_sample_rate
[ 41%] Linking CXX shared library ../../../lib/pluginssrv/libmodamsrv.so
make[2]: *** [pluginssrv/channelrx/demodfreedv/CMakeFiles/demodfreedvsrv.dir/build.make:76: pluginssrv/channelrx/demodfreedv/CMakeFiles/demodfreedvsrv.dir/freedvdemod.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:6247: pluginssrv/channelrx/demodfreedv/CMakeFiles/demodfreedvsrv.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 41%] Building CXX object pluginssrv/channeltx/modssb/CMakeFiles/modssbsrv.dir/ssbmodsettings.cpp.o
[ 42%] Building CXX object pluginssrv/channeltx/modnfm/CMakeFiles/modnfmsrv.dir/nfmmodwebapiadapter.cpp.o
[ 42%] Built target modamsrv
[ 42%] Building CXX object pluginssrv/channeltx/modssb/CMakeFiles/modssbsrv.dir/ssbmodwebapiadapter.cpp.o
[ 42%] Building CXX object pluginssrv/channelrx/freqtracker/CMakeFiles/freqtrackersrv.dir/freqtrackerwebapiadapter.cpp.o
[ 42%] Building CXX object pluginssrv/channelrx/freqtracker/CMakeFiles/freqtrackersrv.dir/freqtrackerplugin.cpp.o
[ 42%] Building CXX object pluginssrv/channelrx/demodbfm/CMakeFiles/demodbfmsrv.dir/rdsparser.cpp.o
[ 43%] Building CXX object pluginssrv/channelrx/demodbfm/CMakeFiles/demodbfmsrv.dir/rdstmc.cpp.o
[ 43%] Linking CXX shared library ../../../lib/pluginssrv/libmodssbsrv.so
[ 43%] Linking CXX shared library ../../../lib/pluginssrv/libmodnfmsrv.so
[ 43%] Linking CXX shared library ../../../lib/pluginssrv/libremotesinksrv.so
[ 43%] Linking CXX shared library ../../../lib/pluginssrv/libfreqtrackersrv.so
[ 43%] Built target modssbsrv
[ 43%] Built target remotesinksrv
[ 43%] Built target modnfmsrv
[ 43%] Built target freqtrackersrv
[ 43%] Linking CXX shared library ../../../lib/pluginssrv/libdemodbfmsrv.so
[ 43%] Built target demodbfmsrv
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/yrhxxb63qwv5brx7k662zr9ircmb6xrn-sdrangel-4.11.6.drv' failed with exit code 2
error: build of '/nix/store/yrhxxb63qwv5brx7k662zr9ircmb6xrn-sdrangel-4.11.6.drv' failed
```
