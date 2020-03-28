From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sat, 28 Mar 2020 11:18:24 +0000
Message-ID: <61253.c605432956@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-605432956
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer a backtrace would be nice (why don't we get a backtrace?), but I'll try to find the offending snippet.

Edit: here is a backtrace:
```
Imported DLC!                                                                                                                                                                                                                                                                  
CREATING PROJECT                                                                                                                                                                                                                                                               
Created "/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/videos"                                                                                                                                                                                            
Created "/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/labeled-data"                                                                                                                                                                                      
Created "/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/training-datasets"                                                                                                                                                                                 
Created "/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/dlc-models"                                                                                                                                                                                        
Copying the videos                                                                                                                                                                                                                                                             
/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/videos/reachingvideo1.avi                                                                                                                                                                                   
VIDIOC_REQBUFS: Inappropriate ioctl for device                                                                                                                                                                                                                                 
Cannot open the video file!                                                                                                                                                                                                                                                    
Generated "/run/user/1000/tmp.k2PBGUoiP6/source/examples/TEST-Alex-2020-03-28/config.yaml"                                                                                                                                                                                     
                                                                                                                                                                                                                                                                               
A new project with name TEST-Alex-2020-03-28 is created at /run/user/1000/tmp.k2PBGUoiP6/source/examples and a configurable file (config.yaml) is stored there. Change the parameters in this file to adapt to your project's needs.                                           
 Once you have changed the configuration file, use the function 'extract_frames' to select frames for labeling.                                                                                                                                                                
. [OPTIONAL] Use the function 'add_new_videos' to add new videos to your project (at any stage).                                                                                                                                                                               
EXTRACTING FRAMES                                                                                                                                                                                                                                                              
Config file read successfully.                                                                                                                                                                                                                                                 
Traceback (most recent call last):                                                                                                                                                                                                                                             
  File "testscript.py", line 55, in <module>                                                                                                                                                                                                                                   
    deeplabcut.extract_frames(path_config_file,mode='automatic',userfeedback=False)                                                                                                                                                                                            
  File "/nix/store/0rqz6aqpp35zl71s1a9ljs2amjv6hz2r-python3.7-deeplabcut-2.1.6/lib/python3.7/site-packages/deeplabcut/generate_training_dataset/frame_extraction.py", line 119, in extract_frames                                                                              
    videos = cfg['video_sets'].keys()                                                                                                                                                                                                                                          
AttributeError: 'NoneType' object has no attribute 'keys'                                                        
```
