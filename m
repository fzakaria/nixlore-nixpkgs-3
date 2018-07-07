From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.12 -> 0.19.0
Date: Sat, 07 Jul 2018 22:21:18 +0000
Message-ID: <42988.c403246520@nixpkgs.nixlore.dev>
In-Reply-To: <42988@nixpkgs.nixlore.dev>
References: <42988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42988#issuecomment-403246520
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the krita build fail:

```
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp: In member function 'bool KDcrawIface::KDcraw::Private::loadFromLibraw(const QString&, QByteArray&, int&, int&, int&)':
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:381:32: error: 'struct libraw_output_params_t' has no member named 'linenoise'
             raw.imgdata.params.linenoise    = m_parent->m_rawDecodingSettings.NRThreshold * 2.11E-5 + 0.00111111;
                                ^~~~~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:382:32: error: 'struct libraw_output_params_t' has no member named 'cfaline'
             raw.imgdata.params.cfaline      = true;
                                ^~~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:389:32: error: 'struct libraw_output_params_t' has no member named 'lclean'
             raw.imgdata.params.lclean       = m_parent->m_rawDecodingSettings.NRThreshold     * 5E-5;
                                ^~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:390:32: error: 'struct libraw_output_params_t' has no member named 'cclean'
             raw.imgdata.params.cclean       = m_parent->m_rawDecodingSettings.NRChroThreshold * 5E-5;
                                ^~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:391:32: error: 'struct libraw_output_params_t' has no member named 'cfa_clean'
             raw.imgdata.params.cfa_clean    = true;
                                ^~~~~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:398:32: error: 'struct libraw_output_params_t' has no member named 'linenoise'
             raw.imgdata.params.linenoise    = 0;
                                ^~~~~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:399:32: error: 'struct libraw_output_params_t' has no member named 'cfaline'
             raw.imgdata.params.cfaline      = false;
                                ^~~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:400:32: error: 'struct libraw_output_params_t' has no member named 'lclean'
             raw.imgdata.params.lclean       = 0;
                                ^~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:401:32: error: 'struct libraw_output_params_t' has no member named 'cclean'
             raw.imgdata.params.cclean       = 0;
                                ^~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:402:32: error: 'struct libraw_output_params_t' has no member named 'cfa_clean'
             raw.imgdata.params.cfa_clean    = false;
                                ^~~~~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:408:24: error: 'struct libraw_output_params_t' has no member named 'ca_correc'; did you mean 'exp_correc'?
     raw.imgdata.params.ca_correc  = m_parent->m_rawDecodingSettings.enableCACorrection;
                        ^~~~~~~~~
                        exp_correc
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:409:24: error: 'struct libraw_output_params_t' has no member named 'cared'
     raw.imgdata.params.cared      = m_parent->m_rawDecodingSettings.caMultiplier[0];
                        ^~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:410:24: error: 'struct libraw_output_params_t' has no member named 'cablue'
     raw.imgdata.params.cablue     = m_parent->m_rawDecodingSettings.caMultiplier[1];
                        ^~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:464:24: error: 'struct libraw_output_params_t' has no member named 'eeci_refine'
     raw.imgdata.params.eeci_refine    = m_parent->m_rawDecodingSettings.eeciRefine;
                        ^~~~~~~~~~~
/build/krita-4.0.3/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw_p.cpp:465:24: error: 'struct libraw_output_params_t' has no member named 'es_med_passes'; did you mean 'med_passes'?
     raw.imgdata.params.es_med_passes  = m_parent->m_rawDecodingSettings.esMedPasses;
                        ^~~~~~~~~~~~~
                        med_passes
```
