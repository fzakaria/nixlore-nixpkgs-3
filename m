From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amarok not working with phonon + gstreamer + pulseaudio + kde5
Date: Wed, 22 Mar 2017 02:01:39 +0000
Message-ID: <16588.c288275883@nixpkgs.nixlore.dev>
In-Reply-To: <16588@nixpkgs.nixlore.dev>
References: <16588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16588#issuecomment-288275883
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an update on the current state: seems to be about the same as before.  On current `nixos-unstable` (@2839b101f9), `PHONON_BACKEND_DEBUG=3 PHONON_SUBSYSTEM_DEBUG=1 amarok --debug` still prints:

```
amarok:     BEGIN: void EngineController::initializePhonon() 
PHONON-GST       [WARNING] "Warning: You do not seem to have the base GStreamer plugins installed.
          All audio and video support has been disabled" 
PHONON-GST       [WARNING] "Warning: You do not seem to have the base GStreamer plugins installed.
          All audio and video support has been disabled" 
PHONON-GST       Using GStreamer 0.10.36 
Phonon::GStreamer::Backend: Failed to initialize GStreamer
PHONON-GST       [WARNING] Backend class 2 is not going to be created because GStreamer init failed. 
PHONON-GST       [WARNING] Backend class 3 is not going to be created because GStreamer init failed. 
PHONON-GST       [WARNING] Backend class 0 is not going to be created because GStreamer init failed. 
WARNING: Phonon::createPath: Cannot connect  Phonon::MediaObject ( no objectName ) to  Phonon::AudioDataOutput ( no objectName ). 
PHONON-GST       [WARNING] Backend class 0 is not going to be created because GStreamer init failed. 
WARNING: Phonon::createPath: Cannot connect  Phonon::MediaObject ( no objectName ) to  Phonon::AudioOutput ( no objectName ). 
PHONON-GST       [WARNING] Backend class 0 is not going to be created because GStreamer init failed. 
PHONON-GST       [WARNING] Backend class 0 is not going to be created because GStreamer init failed. 
PHONON-GST       [WARNING] Backend class 1 is not going to be created because GStreamer init failed. 
PHONON-GST       [WARNING] Backend class 1 is not going to be created because GStreamer init failed. 
PHONON-GST       [WARNING] Backend class 0 is not going to be created because GStreamer init failed. 
amarok:       [EngineController] Tick Interval (actual):  100 
PHONON-GST       [WARNING] Backend class 0 is not going to be created because GStreamer init failed. 
amarok:     END__: void EngineController::initializePhonon() [Took: 0.076s] 
```

... but the UI is responsive.  With the `environment.profileRelativeEnvVars` and `environment.systemPackages` changes from the description reapplied, amarok still hangs on startup.
